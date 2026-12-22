import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grafometria/l10n/app_localizations.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../monetization/contribution_store.dart';
import '../application/grafometry_analyzer.dart';
import '../application/printed_text_guard.dart';
import '../domain/writer_profile.dart';

class AnalyzerPage extends StatefulWidget {
  const AnalyzerPage({
    super.key,
    this.enableMonetization = true,
    required this.onLocaleChanged,
    this.localeOverrideCode,
  });

  /// Enables the voluntary contribution flow (Google Play Billing).
  /// The app never shows ads and never locks features behind a payment.
  final bool enableMonetization;
  final ValueChanged<String?> onLocaleChanged;
  final String? localeOverrideCode;

  @override
  State<AnalyzerPage> createState() => _AnalyzerPageState();
}

enum _ShareTarget { whatsapp, telegram, tiktok, instagram, facebook, system }

class _AnalyzerPageState extends State<AnalyzerPage> {
  static const _consentKey = 'graphometry_consent_v2';
  static const _consentVersion = 'consent_2026_03';
  static const _directShareChannel = MethodChannel(
    'com.grafometria.grafometria/direct_share',
  );
  static Uint8List? _sessionCapturedBytes;
  static WriterProfile? _sessionProfile;

  final _picker = ImagePicker();
  final _analyzer = GrafometryAnalyzer();
  final _scanCounter = const ScanCounterStore();
  final _shareTempFiles = <File>[];
  PrintedTextGuard? _printedTextGuard;
  ContributionStore? _contributionStore;
  StreamSubscription<ContributionEvent>? _contributionSubscription;

  Uint8List? _capturedBytes;
  WriterProfile? _profile;

  bool _isAnalyzing = false;
  bool _isLoadingConsent = true;
  bool _hasComplianceConsent = false;
  bool _consentDraft = false;
  String? _infoMessage;
  String? _errorMessage;

  bool get _isWidgetTest => const bool.fromEnvironment('FLUTTER_TEST');
  AppLocalizations get _l10n => AppLocalizations.of(context)!;

  bool get _isMobilePlatform {
    if (kIsWeb) {
      return false;
    }
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  bool get _supportsContributions =>
      widget.enableMonetization && !_isWidgetTest && _isMobilePlatform;

  String get _contributionPriceLabel =>
      _contributionStore?.priceLabel ?? ContributionStore.fallbackPriceLabel;

  @override
  void initState() {
    super.initState();
    if (!_isWidgetTest && _isMobilePlatform) {
      _printedTextGuard = MlKitPrintedTextGuard();
    }
    _restoreSessionResult();
    if (_isWidgetTest) {
      _isLoadingConsent = false;
      _hasComplianceConsent = true;
      _consentDraft = true;
    } else {
      unawaited(_loadConsentState().then((_) => _recoverLostData()));
    }
    if (_supportsContributions) {
      _initContributions();
    }
  }

  void _restoreSessionResult() {
    _capturedBytes = _sessionCapturedBytes;
    _profile = _sessionProfile;
  }

  @override
  void dispose() {
    _contributionSubscription?.cancel();
    _contributionStore?.dispose();
    unawaited(_printedTextGuard?.close() ?? Future<void>.value());
    for (final file in _shareTempFiles) {
      unawaited(_deleteQuietly(file));
    }
    super.dispose();
  }

  static Future<void> _deleteQuietly(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }

  Future<void> _loadConsentState() async {
    var accepted = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      accepted = prefs.getString(_consentKey) == _consentVersion;
    } catch (_) {}
    if (!mounted) {
      return;
    }
    setState(() {
      _isLoadingConsent = false;
      _hasComplianceConsent = accepted;
      _consentDraft = accepted;
    });
  }

  Future<void> _saveConsent(bool accepted) async {
    if (_isWidgetTest) {
      return;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      if (accepted) {
        await prefs.setString(_consentKey, _consentVersion);
      } else {
        await prefs.remove(_consentKey);
      }
    } catch (_) {}
  }

  void _initContributions() {
    final store = ContributionStore();
    _contributionStore = store;
    _contributionSubscription = store.events.listen(_onContributionEvent);
    unawaited(
      store.init().then((_) {
        if (mounted) {
          // Refresh the localized store price.
          setState(() {});
        }
      }),
    );
  }

  void _onContributionEvent(ContributionEvent event) {
    if (!mounted) {
      return;
    }
    final message = switch (event) {
      ContributionEvent.pending => _l10n.contributionPending,
      ContributionEvent.thanks => _l10n.contributionThanks,
      ContributionEvent.canceled => _l10n.purchaseCanceled,
      ContributionEvent.failed => _l10n.purchaseFailed,
    };
    setState(() {
      _infoMessage = message;
    });
    _showSnack(message);
  }

  void _showSnack(String message) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _recoverLostData() async {
    if (!_hasComplianceConsent || !mounted) {
      return;
    }
    try {
      final lostData = await _picker.retrieveLostData();
      final file = lostData.file;
      if (lostData.isEmpty || file == null) {
        return;
      }
      await _analyzeCapture(file);
    } catch (_) {}
  }

  Future<void> _captureLivePhoto() async {
    if (_isLoadingConsent || _isAnalyzing) {
      return;
    }
    if (!_hasComplianceConsent) {
      await _openPolicySheet();
      return;
    }
    final XFile? file;
    try {
      file = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        imageQuality: 92,
        maxWidth: 2200,
      );
    } on PlatformException {
      if (mounted) {
        setState(() {
          _errorMessage = _l10n.cameraUnavailable;
        });
      }
      return;
    }
    if (file == null) {
      return;
    }
    await _analyzeCapture(file);
  }

  Future<void> _analyzeCapture(XFile file) async {
    if (!mounted) {
      await _eraseTemporaryCapture(file);
      return;
    }
    setState(() {
      _profile = null;
      _errorMessage = null;
      _infoMessage = null;
      _isAnalyzing = true;
    });
    _sessionProfile = null;

    WriterProfile? profile;
    String? error;
    try {
      final bytes = await file.readAsBytes();
      _sessionCapturedBytes = bytes;
      if (mounted) {
        setState(() {
          _capturedBytes = bytes;
        });
      }
      final printedInspection = await _inspectPrintedText(file.path);
      if (printedInspection.isLikelyPrinted) {
        error = mounted ? _l10n.errorHandwritingRequired : null;
      } else {
        profile = await _analyzer.analyze(bytes);
      }
    } catch (caught) {
      error = mounted ? _localizedAnalyzerError(caught) : null;
    } finally {
      await _eraseTemporaryCapture(file);
    }

    if (!mounted) {
      return;
    }
    setState(() {
      _isAnalyzing = false;
      _profile = profile;
      _errorMessage = error;
    });
    if (profile == null) {
      return;
    }
    _sessionProfile = profile;
    final completedScans = await _registerCompletedScan();
    await _openResultPopup();
    if (ContributionPromptPolicy.shouldPromptAfter(completedScans)) {
      await _maybePromptContribution();
    }
  }

  Future<int> _registerCompletedScan() async {
    if (_isWidgetTest) {
      return 0;
    }
    try {
      return await _scanCounter.increment();
    } catch (_) {
      return 0;
    }
  }

  Future<void> _maybePromptContribution() async {
    final store = _contributionStore;
    if (!mounted || store == null) {
      return;
    }
    // In release builds, only ask when the product is really purchasable.
    // Debug builds always show the dialog so the flow can be checked.
    if (!store.isReady && !kDebugMode) {
      return;
    }
    await _openContributionDialog();
  }

  Future<void> _openContributionDialog() async {
    final store = _contributionStore;
    if (!mounted || store == null) {
      return;
    }
    final contribute = await showDialog<bool>(
      context: context,
      builder: (context) => _ContributionDialog(
        priceLabel: store.priceLabel,
        available: store.isReady,
      ),
    );
    if (contribute != true || !mounted) {
      return;
    }
    setState(() {
      _infoMessage = _l10n.openingSecureCheckout;
    });
    final started = await store.contribute();
    if (!started && mounted) {
      setState(() {
        _infoMessage = _l10n.contributionUnavailable;
      });
    }
  }

  Future<PrintedTextInspection> _inspectPrintedText(String imagePath) async {
    final guard = _printedTextGuard;
    if (guard == null) {
      return const PrintedTextInspection.none();
    }

    try {
      return await guard.inspect(imagePath);
    } catch (_) {
      return const PrintedTextInspection.none();
    }
  }

  String _localizedAnalyzerError(Object error) {
    switch (AnalyzerRejection.fromError(error)) {
      case AnalyzerRejection.unsupportedFormat:
        return _l10n.errorUnsupportedImageFormat;
      case AnalyzerRejection.imageTooSmall:
        return _l10n.errorImageTooSmall;
      case AnalyzerRejection.notEnoughHandwriting:
        return _l10n.errorNotEnoughHandwriting;
      case AnalyzerRejection.handwritingRequired:
        return _l10n.errorHandwritingRequired;
      case null:
        return _l10n.errorAnalysisFailed;
    }
  }

  Future<void> _eraseTemporaryCapture(XFile file) async {
    if (kIsWeb || file.path.isEmpty) {
      return;
    }
    await _deleteQuietly(File(file.path));
  }

  Future<void> _openResultPopup() async {
    final profile = _profile;
    if (!mounted || profile == null) {
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (context) => _ResultPopup(
        profile: profile,
        onShare: _shareResultToTarget,
        onOpenPolicy: _openPolicySheet,
      ),
    );
  }

  String _shareText() {
    final profile = _profile!;
    final lines = <String>[
      _l10n.shareMyResult,
      profile.quickSummary(_l10n),
      _l10n.shareConfidenceLine(
        profile.confidenceLabel(_l10n),
        (profile.confidenceScore * 100).toStringAsFixed(0),
      ),
    ];
    lines.add(_l10n.shareDetailedMetricsHeader);
    for (final metric in profile.detailedMetrics(_l10n)) {
      lines.add('- ${metric.name}: ${metric.valueText}');
    }
    lines.add(_l10n.shareTryApp);
    return lines.join('\n');
  }

  Future<XFile?> _buildShareCard() async {
    final profile = _profile;
    if (profile == null) {
      return null;
    }

    const width = 1080.0;
    const height = 1820.0;
    const padding = 72.0;
    final contentWidth = width - (padding * 2);
    final metrics = profile.detailedMetrics(_l10n);
    final shareMetrics = metrics;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width, height),
      Paint()..color = const Color(0xFFF1F7F8),
    );

    final cardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(28, 28, width - 56, height - 56),
      const Radius.circular(36),
    );
    canvas.drawRRect(cardRect, Paint()..color = Colors.white);

    double drawText(
      String text, {
      required double x,
      required double y,
      required TextStyle style,
      int? maxLines,
    }) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: TextDirection.ltr,
        maxLines: maxLines,
        ellipsis: '…',
      )..layout(maxWidth: contentWidth);
      painter.paint(canvas, Offset(x, y));
      return y + painter.height;
    }

    double drawPill(
      String text, {
      required double x,
      required double y,
      required Color background,
      required Color foreground,
    }) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: foreground,
            fontWeight: FontWeight.w700,
            fontSize: 30,
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 2,
        ellipsis: '…',
      )..layout(maxWidth: contentWidth - 28);
      final pillHeight = painter.height + 20;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, contentWidth, pillHeight),
          const Radius.circular(999),
        ),
        Paint()..color = background,
      );
      painter.paint(canvas, Offset(x + 14, y + 10));
      return y + pillHeight;
    }

    final signal = profile.overallSignal;
    final signalTitle = _overallSignalTitle(signal, _l10n);
    final signalSummary = profile.overallStateSummary(_l10n);
    final confidenceLine = _l10n.reliabilityLine(
      profile.confidenceLabel(_l10n),
      (profile.confidenceScore * 100).toStringAsFixed(0),
    );

    var y = padding;
    y = drawText(
      _l10n.graphometryResult,
      x: padding,
      y: y,
      style: const TextStyle(
        fontSize: 52,
        fontWeight: FontWeight.w800,
        color: Color(0xFF10212B),
      ),
      maxLines: 1,
    );
    y += 18;
    y = drawPill(
      signalTitle,
      x: padding,
      y: y,
      background: _signalBg(signal),
      foreground: _signalFg(signal),
    );
    y += 18;
    y = drawText(
      signalSummary,
      x: padding,
      y: y,
      style: const TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: Color(0xFF132028),
      ),
      maxLines: 3,
    );
    y += 10;
    y = drawText(
      confidenceLine,
      x: padding,
      y: y,
      style: const TextStyle(fontSize: 30, color: Color(0xFF4C5A66)),
      maxLines: 1,
    );
    y += 24;

    y = drawText(
      profile.detailedNarrative(_l10n),
      x: padding,
      y: y,
      style: const TextStyle(
        fontSize: 31,
        color: Color(0xFF1A2A32),
        height: 1.3,
      ),
      maxLines: 8,
    );
    y += 16;

    final bottomLimit = height - 180;
    for (final metric in shareMetrics) {
      final metricLine =
          '${metric.name}: ${metric.valueText} · ${_signalLabel(metric.signal, _l10n)}';
      y = drawText(
        metricLine,
        x: padding,
        y: y,
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: Color(0xFF14222A),
        ),
        maxLines: 1,
      );
      y += 4;
      y = drawText(
        metric.explanation,
        x: padding,
        y: y,
        style: const TextStyle(
          fontSize: 26,
          color: Color(0xFF4C5A66),
          height: 1.3,
        ),
        maxLines: 2,
      );
      y += 14;
      if (y > bottomLimit) {
        break;
      }
    }

    drawText(
      _l10n.shareTryApp,
      x: padding,
      y: (y + 8).clamp(padding, height - 120).toDouble(),
      style: const TextStyle(fontSize: 26, color: Color(0xFF6A7884)),
      maxLines: 1,
    );

    final picture = recorder.endRecording();
    final rendered = await picture.toImage(width.toInt(), height.toInt());
    final pngBytes = (await rendered.toByteData(
      format: ui.ImageByteFormat.png,
    ))?.buffer.asUint8List();
    if (pngBytes == null) {
      return null;
    }
    final decoded = img.decodePng(pngBytes);
    if (decoded == null) {
      return null;
    }
    final jpegBytes = img.encodeJpg(decoded, quality: 90);
    final tempDir = await Directory.systemTemp.createTemp('grafometria_share_');
    final file = File(
      '${tempDir.path}${Platform.pathSeparator}result_'
      '${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    await file.writeAsBytes(jpegBytes, flush: true);
    _shareTempFiles.add(file);
    if (_shareTempFiles.length > 8) {
      final expired = _shareTempFiles.removeAt(0);
      unawaited(() async {
        try {
          await expired.delete();
        } catch (_) {}
      }());
    }
    return XFile(file.path, mimeType: 'image/jpeg');
  }

  Future<void> _shareResultToTarget(_ShareTarget target) async {
    if (_profile == null) {
      return;
    }
    var text = _shareText();
    if (target == _ShareTarget.whatsapp) {
      text = _truncateShareText(text, 900);
    }
    if (target == _ShareTarget.instagram || target == _ShareTarget.tiktok) {
      text = _truncateShareText(text, 280);
    }
    XFile? card;
    try {
      card = await _buildShareCard();
    } catch (_) {}

    if (defaultTargetPlatform == TargetPlatform.android &&
        (target == _ShareTarget.whatsapp || target == _ShareTarget.instagram)) {
      if (target == _ShareTarget.whatsapp) {
        final packages = <String>['com.whatsapp', 'com.whatsapp.w4b'];
        for (final packageName in packages) {
          final attempts = <Future<bool> Function()>[
            () => _shareDirectAndroid(
              packageName: packageName,
              text: text,
              imagePath: card?.path,
              includeTextWithImage: false,
            ),
            () => _shareDirectAndroid(
              packageName: packageName,
              text: text,
              imagePath: card?.path,
              includeTextWithImage: true,
            ),
            () => _shareDirectAndroid(
              packageName: packageName,
              text: text,
              imagePath: null,
              includeTextWithImage: false,
            ),
          ];
          for (final attempt in attempts) {
            if (await attempt()) {
              return;
            }
          }
        }

        final schemeUri = Uri.parse(
          'whatsapp://send?text=${Uri.encodeComponent(text)}',
        );
        if (await canLaunchUrl(schemeUri)) {
          await launchUrl(schemeUri, mode: LaunchMode.externalApplication);
          return;
        }
      } else {
        final shared = await _shareDirectAndroid(
          packageName: 'com.instagram.android',
          text: text,
          imagePath: card?.path,
          includeTextWithImage: false,
        );
        if (shared) {
          return;
        }
      }
    }

    final preferMediaOnly =
        target == _ShareTarget.instagram || target == _ShareTarget.tiktok;

    Future<void> shareAttempt({String? textPayload, List<XFile>? files}) async {
      await SharePlus.instance.share(
        ShareParams(
          text: textPayload,
          subject: _l10n.graphometryResult,
          files: files,
        ),
      );
    }

    try {
      await shareAttempt(
        textPayload: preferMediaOnly ? null : text,
        files: card == null ? null : [card],
      );
      return;
    } catch (_) {}

    if (card != null) {
      try {
        await shareAttempt(files: [card]);
        return;
      } catch (_) {}
    }

    try {
      await shareAttempt(textPayload: text);
      return;
    } catch (_) {
      if (target == _ShareTarget.whatsapp) {
        final uri = Uri.parse(
          'https://wa.me/?text=${Uri.encodeComponent(text)}',
        );
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          return;
        }
      }
    }

    _showSnack(_l10n.shareFailed);
  }

  Future<bool> _shareDirectAndroid({
    required String packageName,
    required String text,
    String? imagePath,
    required bool includeTextWithImage,
  }) async {
    try {
      final result = await _directShareChannel
          .invokeMethod<bool>('shareToPackage', <String, dynamic>{
            'packageName': packageName,
            'text': text,
            'imagePath': imagePath,
            'mimeType': 'image/jpeg',
            'includeTextWithImage': includeTextWithImage,
          });
      return result ?? false;
    } catch (_) {
      return false;
    }
  }

  String _truncateShareText(String input, int maxChars) {
    if (input.length <= maxChars || maxChars < 8) {
      return input;
    }
    return '${input.substring(0, maxChars - 3)}...';
  }

  Future<void> _openPolicySheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => _PolicySheet(
        accepted: _hasComplianceConsent,
        onAccept: () async {
          await _saveConsent(true);
          if (!mounted) {
            return;
          }
          setState(() {
            _hasComplianceConsent = true;
            _consentDraft = true;
            _infoMessage = _l10n.privacyAccepted;
          });
        },
        onWithdraw: () async {
          await _saveConsent(false);
          if (!mounted) {
            return;
          }
          setState(() {
            _hasComplianceConsent = false;
            _consentDraft = false;
            _infoMessage = _l10n.consentWithdrawn;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          PopupMenuButton<String>(
            tooltip: l10n.languageTooltip,
            icon: const Icon(Icons.language_outlined),
            onSelected: (value) {
              final nextCode = value == 'system' ? null : value;
              widget.onLocaleChanged(nextCode);
            },
            itemBuilder: (context) {
              final selectedCode = widget.localeOverrideCode;
              PopupMenuItem<String> item(
                String value,
                String label, {
                required bool selected,
              }) {
                return PopupMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      Expanded(child: Text(label)),
                      if (selected) const Icon(Icons.check_rounded, size: 18),
                    ],
                  ),
                );
              }

              return [
                item(
                  'system',
                  l10n.languageSystemDefault,
                  selected: selectedCode == null,
                ),
                item('en', 'English', selected: selectedCode == 'en'),
                item('it', 'Italiano', selected: selectedCode == 'it'),
                item('es', 'Español', selected: selectedCode == 'es'),
                item('fr', 'Français', selected: selectedCode == 'fr'),
                item('de', 'Deutsch', selected: selectedCode == 'de'),
              ];
            },
          ),
          if (_supportsContributions)
            IconButton(
              onPressed: _openContributionDialog,
              icon: const Icon(Icons.favorite_border_rounded),
              tooltip: l10n.supportTooltip,
            ),
          IconButton(
            onPressed: _openPolicySheet,
            icon: const Icon(Icons.policy_outlined),
            tooltip: l10n.privacyTooltip,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE8F6F2), Color(0xFFF6FAFD)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headerCard(
                  isBusy: _isAnalyzing || _isLoadingConsent,
                ),
                const SizedBox(height: 12),
                const _TrustCard(),
                const SizedBox(height: 12),
                if (_isLoadingConsent)
                  _BusyCard(message: l10n.loadingPrivacySettings)
                else if (!_hasComplianceConsent)
                  _ConsentCard(
                    checked: _consentDraft,
                    onChecked: (value) => setState(() => _consentDraft = value),
                    onOpenPolicy: _openPolicySheet,
                    onAccept: () async {
                      if (!_consentDraft) {
                        setState(() {
                          _infoMessage = l10n.tickConsentBeforeContinuing;
                        });
                        return;
                      }
                      await _saveConsent(true);
                      if (!mounted) {
                        return;
                      }
                      setState(() {
                        _hasComplianceConsent = true;
                        _infoMessage = l10n.consentSavedCameraEnabled;
                      });
                    },
                  ),
                const SizedBox(height: 12),
                _ImagePreview(bytes: _capturedBytes),
                const SizedBox(height: 14),
                if (_infoMessage != null) ...[
                  _InfoCard(message: _infoMessage!),
                  const SizedBox(height: 12),
                ],
                if (_isAnalyzing)
                  _BusyCard(message: l10n.analyzingPreparingResultPopup)
                else if (_errorMessage != null)
                  _ErrorCard(message: _errorMessage!)
                else if (_profile != null)
                  _ResultReadyCard(
                    onOpenResult: _openResultPopup,
                    onShare: () => _shareResultToTarget(_ShareTarget.system),
                  )
                else
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        l10n.homeIntro(_contributionPriceLabel),
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerCard({required bool isBusy}) {
    final l10n = AppLocalizations.of(context)!;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF0F766E), Color(0xFF155E75)],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.appTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.headerSubtitle,
              style: TextStyle(color: Color(0xFFE5F8F7), height: 1.35),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: isBusy ? null : _captureLivePhoto,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0F766E),
              ),
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l10n.captureLivePhoto),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustCard extends StatelessWidget {
  const _TrustCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _TrustPill(
              icon: Icons.videocam_outlined,
              label: l10n.trustLiveCameraOnly,
            ),
            _TrustPill(
              icon: Icons.folder_off_outlined,
              label: l10n.trustNoGalleryOrFile,
            ),
            _TrustPill(
              icon: Icons.auto_delete_outlined,
              label: l10n.trustTemporaryCleanup,
            ),
            _TrustPill(icon: Icons.block_outlined, label: l10n.trustNoAds),
          ],
        ),
      ),
    );
  }
}

class _TrustPill extends StatelessWidget {
  const _TrustPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFE7F4F2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: const Color(0xFF0F766E)),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConsentCard extends StatelessWidget {
  const _ConsentCard({
    required this.checked,
    required this.onChecked,
    required this.onOpenPolicy,
    required this.onAccept,
  });

  final bool checked;
  final ValueChanged<bool> onChecked;
  final VoidCallback onOpenPolicy;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      color: const Color(0xFFFDF7E8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.gavel_outlined, color: Color(0xFF7A5B00)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.consentRequiredTitle,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(l10n.consentRequiredBody),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: checked,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (value) => onChecked(value ?? false),
              title: Text(l10n.consentCheckbox),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TextButton(
                  onPressed: onOpenPolicy,
                  child: Text(l10n.readPolicy),
                ),
                FilledButton(
                  onPressed: onAccept,
                  child: Text(l10n.acceptAndContinue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.bytes});

  final Uint8List? bytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (bytes == null) {
      return Container(
        width: double.infinity,
        height: 210,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0x33000000)),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(child: Text(l10n.noCaptureYet)),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.memory(
        bytes!,
        width: double.infinity,
        height: 230,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFE9F3FF),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Color(0xFF144E84)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Color(0xFF144E84)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BusyCard extends StatelessWidget {
  const _BusyCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Text(message, style: TextStyle(color: scheme.onErrorContainer)),
      ),
    );
  }
}

class _ResultReadyCard extends StatelessWidget {
  const _ResultReadyCard({
    required this.onOpenResult,
    required this.onShare,
  });

  final VoidCallback onOpenResult;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.resultPopupReadyTitle,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
            const SizedBox(height: 8),
            Text(l10n.resultPopupBody),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: onOpenResult,
                  icon: const Icon(Icons.analytics_outlined),
                  label: Text(l10n.openResultPopup),
                ),
                OutlinedButton.icon(
                  onPressed: onShare,
                  icon: const Icon(Icons.share_outlined),
                  label: Text(l10n.share),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContributionDialog extends StatelessWidget {
  const _ContributionDialog({
    required this.priceLabel,
    required this.available,
  });

  final String priceLabel;
  final bool available;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(
        Icons.favorite_rounded,
        color: Color(0xFFD94A64),
        size: 36,
      ),
      title: Text(l10n.contributionTitle, textAlign: TextAlign.center),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.contributionBody(priceLabel), textAlign: TextAlign.center),
          if (!available) ...[
            const SizedBox(height: 12),
            Text(
              l10n.contributionUnavailable,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ],
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsOverflowButtonSpacing: 8,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.contributionNotNow),
        ),
        FilledButton.icon(
          onPressed: available ? () => Navigator.of(context).pop(true) : null,
          icon: const Icon(Icons.volunteer_activism_outlined),
          label: Text(l10n.contributionButton(priceLabel)),
        ),
      ],
    );
  }
}

class _ResultPopup extends StatefulWidget {
  const _ResultPopup({
    required this.profile,
    required this.onShare,
    required this.onOpenPolicy,
  });

  final WriterProfile profile;
  final Future<void> Function(_ShareTarget target) onShare;
  final Future<void> Function() onOpenPolicy;

  @override
  State<_ResultPopup> createState() => _ResultPopupState();
}

class _ResultPopupState extends State<_ResultPopup>
    with SingleTickerProviderStateMixin {
  static const _scientificReferences = <_ScientificRef>[
    _ScientificRef(
      title:
          'Graphology and personality: an empirical study on validity of handwriting analysis (2010)',
      source: 'Dazzi C et al., PMID: 20229925',
      url: 'https://pubmed.ncbi.nlm.nih.gov/20229925/',
    ),
    _ScientificRef(
      title: 'Handwriting as a correlate of extraversion (1978)',
      source: 'Rosenthal DA et al., PMID: 16367174',
      url: 'https://pubmed.ncbi.nlm.nih.gov/16367174/',
    ),
    _ScientificRef(
      title:
          'Validity and student acceptance of a graphoanalytic approach to personality (1976)',
      source: 'Vestewig RE et al., PMID: 16367342',
      url: 'https://pubmed.ncbi.nlm.nih.gov/16367342/',
    ),
    _ScientificRef(
      title:
          'Computerized assessment of handwriting in de novo Parkinson\'s disease (2024)',
      source: 'Diaz-Feliz C et al., PMID: 39094212',
      url: 'https://pubmed.ncbi.nlm.nih.gov/39094212/',
    ),
    _ScientificRef(
      title:
          'Handwriting Changes in Alzheimer\'s Disease: A Systematic Review (2023)',
      source: 'Fernandes CP et al., PMID: 37718808',
      url: 'https://pubmed.ncbi.nlm.nih.gov/37718808/',
    ),
    _ScientificRef(
      title:
          'The delayed, durable effect of expressive writing on depression, anxiety and stress (2023)',
      source: 'Guo J et al., PMID: 36536513',
      url: 'https://pubmed.ncbi.nlm.nih.gov/36536513/',
    ),
  ];

  late final TabController _tabController;
  String? _localMessage;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _openReference(String url) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!opened && mounted) {
      setState(() {
        _localMessage = AppLocalizations.of(context)!.linkOpenFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = widget.profile;
    final media = MediaQuery.of(context);
    final isCompact = media.size.width < 390;
    final clampedTextScaler = media.textScaler.clamp(
      minScaleFactor: 1.0,
      maxScaleFactor: isCompact ? 1.1 : 1.2,
    );
    const mutedSmall = TextStyle(fontSize: 12, color: Color(0xFF4C5A66));
    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: isCompact ? 8 : 12,
        vertical: isCompact ? 8 : 16,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: MediaQuery(
        data: media.copyWith(textScaler: clampedTextScaler),
        child: SizedBox(
          width: 720,
          height: media.size.height * (isCompact ? 0.92 : 0.88),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              isCompact ? 12 : 14,
              isCompact ? 12 : 14,
              isCompact ? 12 : 14,
              isCompact ? 8 : 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.graphometryResult,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: isCompact ? 17 : 19,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).closeButtonTooltip,
                    ),
                  ],
                ),
                _SignalPill(
                  signal: profile.overallSignal,
                  text: _overallSignalTitle(profile.overallSignal, l10n),
                ),
                const SizedBox(height: 6),
                Text(
                  profile.overallStateSummary(l10n),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.reliabilityLine(
                    profile.confidenceLabel(l10n),
                    (profile.confidenceScore * 100).toStringAsFixed(0),
                  ),
                  style: mutedSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.photoQualityShortLine(
                    (profile.qualityGateScore * 100).toStringAsFixed(0),
                  ),
                  style: mutedSmall,
                ),
                const SizedBox(height: 10),
                TabBar(
                  controller: _tabController,
                  isScrollable: isCompact,
                  tabs: [
                    Tab(text: l10n.tabSummary),
                    Tab(text: l10n.tabDetails),
                    Tab(text: l10n.tabShare),
                  ],
                ),
                const SizedBox(height: 10),
                if (_localMessage != null) ...[
                  _InfoCard(message: _localMessage!),
                  const SizedBox(height: 10),
                ],
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildSummaryTab(l10n),
                      _buildDetailsTab(l10n),
                      _buildShareTab(l10n),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryTab(AppLocalizations l10n) {
    final profile = widget.profile;
    const softCard = Color(0xFFF8FAFB);
    const bold = TextStyle(fontWeight: FontWeight.w700);
    final qualityHints = profile.qualityGateHints(l10n);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (profile.qualityGateNeedsAttention) ...[
            Card(
              color: const Color(0xFFFFF6E5),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.photo_camera_outlined,
                          size: 18,
                          color: Color(0xFF8A5A00),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(l10n.qualityGateTitle, style: bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(l10n.qualityGateBody),
                    for (final hint in qualityHints) Text('• $hint'),
                    const SizedBox(height: 6),
                    Text(
                      l10n.qualityRetakeHint,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF52616D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(profile.quickSummary(l10n)),
                  const SizedBox(height: 8),
                  Text(profile.psychologicalSnapshot(l10n)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          _PsychCueSection(cues: profile.exploratoryCues(l10n)),
          const SizedBox(height: 8),
          Card(
            color: softCard,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.wellbeingSuggestionTitle, style: bold),
                  const SizedBox(height: 6),
                  Text(profile.wellbeingSuggestion(l10n)),
                  const SizedBox(height: 8),
                  Text(
                    profile.confidenceAdvice(l10n),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF52616D),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: softCard,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.legendTitle, style: bold),
                  const SizedBox(height: 6),
                  Text(l10n.legendBody),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.tonalIcon(
              onPressed: () => _tabController.animateTo(1),
              icon: const Icon(Icons.query_stats_rounded),
              label: Text(l10n.seeAllMetrics),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsTab(AppLocalizations l10n) {
    final profile = widget.profile;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(profile.detailedNarrative(l10n)),
            ),
          ),
          const SizedBox(height: 8),
          _PsychCueSection(cues: profile.exploratoryCues(l10n), detailed: true),
          const SizedBox(height: 8),
          ...profile.detailedMetrics(l10n).map((m) => _MetricLine(metric: m)),
          const SizedBox(height: 8),
          Card(
            color: const Color(0xFFF8FAFB),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.scienceRefsTitle,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.scienceRefsDisclaimer,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF52616D),
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final ref in _scientificReferences)
                    _ReferenceTile(
                      reference: ref,
                      openLabel: l10n.openSource,
                      onOpen: () => _openReference(ref.url),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareTab(AppLocalizations l10n) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(l10n.sharePanelText),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ShareButton(
                icon: Icons.chat_bubble_outline,
                label: l10n.whatsappLabel,
                onTap: () => widget.onShare(_ShareTarget.whatsapp),
              ),
              _ShareButton(
                icon: Icons.send_outlined,
                label: l10n.telegramLabel,
                onTap: () => widget.onShare(_ShareTarget.telegram),
              ),
              _ShareButton(
                icon: Icons.music_note_outlined,
                label: l10n.tiktokLabel,
                onTap: () => widget.onShare(_ShareTarget.tiktok),
              ),
              _ShareButton(
                icon: Icons.camera_alt_outlined,
                label: l10n.instagramLabel,
                onTap: () => widget.onShare(_ShareTarget.instagram),
              ),
              _ShareButton(
                icon: Icons.thumb_up_alt_outlined,
                label: l10n.facebookLabel,
                onTap: () => widget.onShare(_ShareTarget.facebook),
              ),
              _ShareButton(
                icon: Icons.ios_share_outlined,
                label: l10n.moreLabel,
                onTap: () => widget.onShare(_ShareTarget.system),
              ),
            ],
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: widget.onOpenPolicy,
            child: Text(l10n.openPrivacyDisclaimer),
          ),
        ],
      ),
    );
  }
}

class _ReferenceTile extends StatelessWidget {
  const _ReferenceTile({
    required this.reference,
    required this.openLabel,
    required this.onOpen,
  });

  final _ScientificRef reference;
  final String openLabel;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFD9E3E8)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                reference.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                reference.source,
                style: const TextStyle(fontSize: 12, color: Color(0xFF52616D)),
              ),
              const SizedBox(height: 6),
              TextButton.icon(
                onPressed: onOpen,
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(openLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignalPill extends StatelessWidget {
  const _SignalPill({required this.signal, required this.text});

  final MetricSignal signal;
  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _signalBg(signal),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          text,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _signalFg(signal),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ScientificRef {
  const _ScientificRef({
    required this.title,
    required this.source,
    required this.url,
  });

  final String title;
  final String source;
  final String url;
}

class _MetricLine extends StatelessWidget {
  const _MetricLine({required this.metric});

  final ProfileMetric metric;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    metric.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 56),
                  child: Text(
                    metric.valueText,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontFeatures: [FontFeature.tabularFigures()],
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: _SignalPill(
                signal: metric.signal,
                text: _signalLabel(metric.signal, l10n),
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: metric.normalizedValue,
                minHeight: 7,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              metric.explanation,
              style: const TextStyle(fontSize: 12, color: Color(0xFF3A4A56)),
            ),
            const SizedBox(height: 6),
            Text(
              metric.ruleText,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF5E6D78),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PsychCueSection extends StatelessWidget {
  const _PsychCueSection({required this.cues, this.detailed = false});

  final List<PsychologicalCue> cues;
  final bool detailed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      color: const Color(0xFFF8FAFB),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.psychCuesTitle,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.psychCuesBody,
              style: const TextStyle(fontSize: 12, color: Color(0xFF52616D)),
            ),
            const SizedBox(height: 10),
            if (!detailed)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: cues
                    .map((cue) => _PsychCueChip(cue: cue))
                    .toList(growable: false),
              )
            else
              Column(
                children: cues
                    .map((cue) => _PsychCueLine(cue: cue))
                    .toList(growable: false),
              ),
          ],
        ),
      ),
    );
  }
}

class _PsychCueChip extends StatelessWidget {
  const _PsychCueChip({required this.cue});

  final PsychologicalCue cue;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _signalBg(cue.signal),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          cue.title,
          style: TextStyle(
            color: _signalFg(cue.signal),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _PsychCueLine extends StatelessWidget {
  const _PsychCueLine({required this.cue});

  final PsychologicalCue cue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD9E3E8)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: _signalFg(cue.signal),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cue.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _signalFg(cue.signal),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cue.detail,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF3A4A56),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148,
      child: FilledButton.tonalIcon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

class _PolicySheet extends StatelessWidget {
  const _PolicySheet({
    required this.accepted,
    required this.onAccept,
    required this.onWithdraw,
  });

  final bool accepted;
  final Future<void> Function() onAccept;
  final Future<void> Function() onWithdraw;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.86,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.policyTitle,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(l10n.policyBody, style: TextStyle(height: 1.38)),
                ),
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stacked = constraints.maxWidth < 430;

                  final withdrawButton = OutlinedButton.icon(
                    onPressed: () async {
                      await onWithdraw();
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: const Icon(Icons.block_outlined),
                    label: Text(
                      accepted ? l10n.withdrawConsent : l10n.keepDisabled,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );

                  final acceptButton = FilledButton.icon(
                    onPressed: () async {
                      await onAccept();
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: const Icon(Icons.check_circle_outline),
                    label: Text(l10n.accept, overflow: TextOverflow.ellipsis),
                  );

                  if (stacked) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        withdrawButton,
                        const SizedBox(height: 10),
                        acceptButton,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: withdrawButton),
                      const SizedBox(width: 10),
                      Expanded(child: acceptButton),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _signalLabel(MetricSignal signal, AppLocalizations l10n) {
  switch (signal) {
    case MetricSignal.green:
      return l10n.signalBalance;
    case MetricSignal.orange:
      return l10n.signalVulnerability;
    case MetricSignal.red:
      return l10n.signalPotentialPathology;
  }
}

String _overallSignalTitle(MetricSignal signal, AppLocalizations l10n) {
  switch (signal) {
    case MetricSignal.green:
      return l10n.overallGreenTitle;
    case MetricSignal.orange:
      return l10n.overallOrangeTitle;
    case MetricSignal.red:
      return l10n.overallRedTitle;
  }
}

Color _signalFg(MetricSignal signal) {
  switch (signal) {
    case MetricSignal.green:
      return const Color(0xFF1E6A3A);
    case MetricSignal.orange:
      return const Color(0xFF9A5E00);
    case MetricSignal.red:
      return const Color(0xFF9B1C1C);
  }
}

Color _signalBg(MetricSignal signal) {
  switch (signal) {
    case MetricSignal.green:
      return const Color(0xFFE4F6E9);
    case MetricSignal.orange:
      return const Color(0xFFFFF3E1);
    case MetricSignal.red:
      return const Color(0xFFFCE8E8);
  }
}
