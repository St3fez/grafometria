// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'HandwritingAnalysis';

  @override
  String get languageTooltip => 'Sprache';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String get privacyTooltip => 'Datenschutz und Haftungsausschluss';

  @override
  String get loadingPrivacySettings => 'Datenschutzeinstellungen werden geladen …';

  @override
  String get tickConsentBeforeContinuing => 'Bitte setzen Sie das Häkchen zur Zustimmung, bevor Sie fortfahren.';

  @override
  String get consentSavedCameraEnabled => 'Zustimmung gespeichert. Kameraaufnahme aktiviert.';

  @override
  String get analyzingPreparingResultPopup => 'Handschrift wird analysiert und das Ergebnis vorbereitet …';

  @override
  String get headerSubtitle => 'Analyse mit der Live-Kamera. Modernes Ergebnisfenster mit klaren Ampel-Indikatoren.';

  @override
  String get captureLivePhoto => 'Live-Foto aufnehmen';

  @override
  String get trustLiveCameraOnly => 'Nur Live-Kamera';

  @override
  String get trustNoGalleryOrFile => 'Keine Galerie, keine Dateien';

  @override
  String get trustTemporaryCleanup => 'Temporäre Fotos werden gelöscht';

  @override
  String get consentRequiredTitle => 'Zustimmung zu Datenschutz und Haftungsausschluss erforderlich';

  @override
  String get consentRequiredBody => 'Bitte lesen Sie Datenschutz und Haftungsausschluss vor der ersten Analyse. Die App dient Bildungszwecken und stellt keine Diagnose.';

  @override
  String get consentCheckbox => 'Ich habe die Richtlinie gelesen und stimme zu.';

  @override
  String get readPolicy => 'Richtlinie lesen';

  @override
  String get acceptAndContinue => 'Akzeptieren und fortfahren';

  @override
  String get noCaptureYet => 'Noch keine Aufnahme. Bitte die Live-Kamera verwenden.';

  @override
  String get resultPopupReadyTitle => 'Ihr Ergebnis ist bereit';

  @override
  String get resultPopupBody => 'Öffnen Sie das Ergebnis für Zusammenfassung, alle Messwerte und Teilen.';

  @override
  String get openResultPopup => 'Ergebnis öffnen';

  @override
  String get share => 'Teilen';

  @override
  String get openingSecureCheckout => 'Sicherer Bezahlvorgang wird geöffnet …';

  @override
  String get purchaseFailed => 'Zahlung nicht abgeschlossen.';

  @override
  String get purchaseCanceled => 'Zahlung abgebrochen.';

  @override
  String get privacyAccepted => 'Datenschutz und Haftungsausschluss akzeptiert.';

  @override
  String get consentWithdrawn => 'Zustimmung widerrufen. Aufnahme deaktiviert.';

  @override
  String get shareMyResult => 'Mein HandwritingAnalysis-Ergebnis:';

  @override
  String shareConfidenceLine(Object label, Object percent) {
    return 'Zuverlässigkeit: $label ($percent %)';
  }

  @override
  String get shareDetailedMetricsHeader => 'Detaillierte Messwerte:';

  @override
  String get shareTryApp => 'Probieren Sie HandwritingAnalysis aus.';

  @override
  String get graphometryResult => 'HandwritingAnalysis-Ergebnis';

  @override
  String reliabilityLine(Object label, Object percent) {
    return 'Zuverlässigkeit: $label ($percent %)';
  }

  @override
  String get confidenceHigh => 'Hoch';

  @override
  String get confidenceMedium => 'Mittel';

  @override
  String get confidenceLow => 'Niedrig';

  @override
  String photoQualityShortLine(Object percent) {
    return 'Fotoqualität: $percent %';
  }

  @override
  String get overallSummaryGreen => 'Regelmäßige Probe: ausgewogenes Schriftbild ohne starke Belastungsmarker.';

  @override
  String get overallSummaryOrange => 'Variable Probe: Stressempfindlichkeit und Spannung vorsichtig deuten.';

  @override
  String get overallSummaryRed => 'Stärker belastete oder unstete Probe: mögliche Ermüdungs- und Spannungsmarker.';

  @override
  String get overallDescriptionGreen => 'Grünes Profil: Diese Probe liegt im regelmäßigeren Bereich, mit gleichmäßigerem Rhythmus, begrenzter Aktivierung und insgesamt geordneterer visueller Ausführung.';

  @override
  String get overallDescriptionOrange => 'Oranges Profil: Diese Probe zeigt mehr Variabilität, mögliche Empfindlichkeit gegenüber situativem Druck und Rhythmusschwankungen, die mit anderen Beobachtungen in Zusammenhang gebracht werden sollten.';

  @override
  String get overallDescriptionRed => 'Rotes Profil: Diese Probe zeigt eine höhere grafische Belastung oder deutliche Diskontinuität. Solche Marker können mit Anspannung, Ermüdung oder unsteter Ausführung einhergehen, sind aber keine Diagnose.';

  @override
  String quickSummaryCompact(Object state, Object baseline, Object slant) {
    return '$state Grundlinien-Tendenz: $baseline. Beziehungsstil: $slant.';
  }

  @override
  String get quickBaselineUp => 'aufsteigend';

  @override
  String get quickBaselineDown => 'absteigend';

  @override
  String get quickBaselineStable => 'stabil';

  @override
  String get quickSlantRight => 'offener';

  @override
  String get quickSlantLeft => 'zurückhaltender';

  @override
  String get quickSlantNeutral => 'ausgewogen';

  @override
  String detailedSpacingNarrative(Object value, Object tendency) {
    return 'Das Abstandsverhältnis $value deutet auf $tendency hin.';
  }

  @override
  String get detailedSpacingAutonomy => 'eine stärkere Autonomie-Tendenz';

  @override
  String get detailedSpacingCloseness => 'eine stärkere Tendenz zu Nähe in Beziehungen';

  @override
  String detailedSizeNarrative(Object value, Object tendency) {
    return 'Die Größenvarianz $value deutet auf $tendency hin.';
  }

  @override
  String get detailedSizeFluctuating => 'eine schwankende Aufmerksamkeitskonstanz';

  @override
  String get detailedSizeStable => 'einen stabilen Aufmerksamkeitsrhythmus';

  @override
  String detailedPenLiftNarrative(Object value, Object tendency) {
    return 'Die Häufigkeit der Stiftabsetzungen $value deutet auf $tendency hin.';
  }

  @override
  String get detailedPenLiftSegmented => 'eine segmentierte kognitive Abfolge';

  @override
  String get detailedPenLiftFluid => 'eine flüssige kognitive Kontinuität';

  @override
  String psychologicalSnapshot(Object baseline, Object slant, Object pressure, Object spacing, Object rhythm) {
    return 'Vorsichtige psychologische Lesart: Grundlinie $baseline, Neigung $slant, der Druck deutet auf $pressure, der Abstand passt zu $spacing, und der Schreibrhythmus wirkt näher an $rhythm.';
  }

  @override
  String get psychPressureHigh => 'höhere innere Aktivierung';

  @override
  String get psychPressureBalanced => 'eine relativ ausgewogene Spannungsregulation';

  @override
  String get psychPressureLow => 'begrenzte Aktivierung oder einen leichteren Strich';

  @override
  String get confidenceAdviceHigh => 'Die Zuverlässigkeit ist für eine explorative Lesart gut, aber das Bild bleibt nur ein visueller Hinweis.';

  @override
  String get confidenceAdviceMedium => 'Die Zuverlässigkeit ist mittel: Nutzen Sie das Ergebnis als Anstoß, nicht als Schlussfolgerung.';

  @override
  String get confidenceAdviceLow => 'Die Zuverlässigkeit ist niedrig: Wiederholen Sie das Foto und vergleichen Sie mehrere Proben, bevor Sie es deuten.';

  @override
  String get wellbeingSuggestionTitle => 'Hinweis zum Wohlbefinden';

  @override
  String get wellbeingSuggestionGreen => 'Wenn die Probe stimmig wirkt, schützen Sie dieses Gleichgewicht mit einfachen Routinen: regelmäßiger Schlaf, kurze Pausen und langsameres Schreiben ohne Eile.';

  @override
  String get wellbeingSuggestionOrange => 'Wenn Anspannung wiederkehrt, helfen oft kurze Pausen, langsameres Atmen, weniger Eile und ein paar Zeilen Tagebuch zur Entlastung.';

  @override
  String get wellbeingSuggestionRed => 'Wenn sich diese Zeichen über mehrere Proben oder zusammen mit echtem Leidensdruck wiederholen, reduzieren Sie Überlastung, schützen Sie Schlaf und Pausen und ziehen Sie qualifizierte Hilfe in Betracht.';

  @override
  String get detailedInterpretationNote => 'Hinweis zur Deutung: Graphomotorische Marker können die Qualität der Schreibbewegung beschreiben, aber die Persönlichkeits-Graphologie ist nicht robust validiert; diese Lesart bleibt explorativ und nicht diagnostisch.';

  @override
  String get psychCuesTitle => 'Explorative psychologische Hinweise';

  @override
  String get psychCuesBody => 'Dies sind Orientierungsbegriffe aus Druck, Regelmäßigkeit und Rhythmus der Schreibbewegung. Sie machen das Profil psychologischer, legen die Person aber nicht endgültig fest.';

  @override
  String get psychCueSerenity => 'Gelassenheit';

  @override
  String get psychCueSerenityDetail => 'Die Schreibbewegung wirkt gut reguliert, mit begrenzter Belastung und recht geordneter Kontinuität.';

  @override
  String get psychCueActivation => 'Aktivierung';

  @override
  String get psychCueActivationDetail => 'Energie ist vorhanden, aber nicht extrem; die Probe sollte im Kontext des Moments gelesen werden.';

  @override
  String get psychCueStress => 'Stress';

  @override
  String get psychCueStressDetail => 'Höherer Druck oder stärkere Fragmentierung können mit situativer Anspannung und Überlastung einhergehen.';

  @override
  String get psychCueStability => 'Stabilität';

  @override
  String get psychCueStabilityDetail => 'Linie und Proportionen bleiben recht kohärent und sprechen für eine stabilere Schreibbewegung.';

  @override
  String get psychCueSensitivity => 'Sensibilität';

  @override
  String get psychCueSensitivityDetail => 'Kleinere Schwankungen der Schreibbewegung können Reaktionen auf den Kontext oder momentane Variabilität widerspiegeln.';

  @override
  String get psychCueDiscontinuity => 'Diskontinuität';

  @override
  String get psychCueDiscontinuityDetail => 'Deutlichere Ausschläge der Schreibbewegung können auf ein weniger regelmäßiges Muster hindeuten.';

  @override
  String get psychCueFluidity => 'Flüssigkeit';

  @override
  String get psychCueFluidityDetail => 'Die Schreibfolge wirkt recht kontinuierlich und nur wenig unterbrochen.';

  @override
  String get psychCueVariability => 'Variabilität';

  @override
  String get psychCueVariabilityDetail => 'Der Rhythmus wechselt zwischen kontinuierlicheren und stärker kontrollierten oder segmentierten Passagen.';

  @override
  String get psychCueFragmentation => 'Fragmentierung';

  @override
  String get psychCueFragmentationDetail => 'Der Rhythmus wirkt stärker unterbrochen oder gebrochen, mit geringerer motorischer Kontinuität.';

  @override
  String get metricBaselineName => 'Grundlinienwinkel';

  @override
  String get metricBaselineExplanation => 'Misst die Stabilität der Zeile und das Abdriften der Richtung in der Schriftprobe.';

  @override
  String get metricBaselineRule => 'Ampelregel: Grün ≤ 4,0°, Orange ≤ 8,1°, Rot > 8,1°.';

  @override
  String get metricSlantName => 'Neigungswinkel';

  @override
  String get metricSlantExplanation => 'Erfasst emotionale Offenheit gegenüber einem eher defensiven Kommunikationsstil.';

  @override
  String get metricSlantRule => 'Ampelregel: Grün ≤ 11,3°, Orange ≤ 18,0°, Rot > 18,0°.';

  @override
  String get metricPressureName => 'Druckindex';

  @override
  String get metricPressureExplanation => 'Schätzt die Ausdruckskraft aus Strichdichte und Dunkelheit.';

  @override
  String get metricPressureRule => 'Ampelregel: Grün 0,38–0,68, Orange 0,28–0,78, Rot außerhalb.';

  @override
  String get metricSpacingName => 'Abstandsverhältnis';

  @override
  String get metricSpacingExplanation => 'Misst das mittlere Verhältnis der Abstände zwischen Strichgruppen.';

  @override
  String get metricSpacingRule => 'Ampelregel: Grün 0,89–1,48, Orange 0,66–1,82, Rot außerhalb.';

  @override
  String get metricSizeVarianceName => 'Größenvarianz';

  @override
  String get metricSizeVarianceExplanation => 'Spiegelt die Konstanz der Buchstabenhöhe und des visuellen Rhythmus wider.';

  @override
  String get metricSizeVarianceRule => 'Ampelregel: Grün ≤ 0,38, Orange ≤ 0,59, Rot > 0,59.';

  @override
  String get metricPenLiftsName => 'Stiftabsetzungen';

  @override
  String get metricPenLiftsExplanation => 'Schätzt, wie segmentiert oder kontinuierlich die motorische Abfolge wirkt.';

  @override
  String get metricPenLiftsRule => 'Ampelregel: Grün ≤ 0,41, Orange ≤ 0,63, Rot > 0,63.';

  @override
  String get qualityGateTitle => 'Qualitätscheck der Aufnahme';

  @override
  String get qualityGateBody => 'Einige Aufnahmebedingungen verringern die Zuverlässigkeit. Verbessern Sie das Foto, bevor Sie den Details vertrauen.';

  @override
  String qualityGateScoreLine(Object percent) {
    return 'Aufnahmequalität: $percent %';
  }

  @override
  String get qualityHintCoverageLow => 'Der Schreibbereich ist im Bildausschnitt zu klein.';

  @override
  String get qualityHintContrastLow => 'Kontrast zu niedrig: mehr Licht, weniger Schatten.';

  @override
  String get qualityHintSharpnessLow => 'Das Bild wirkt unscharf: Kamera ruhig halten und neu fokussieren.';

  @override
  String get qualityHintGeneric => 'Ein oder mehrere Qualitätsfaktoren liegen unter dem optimalen Niveau.';

  @override
  String get qualityRetakeHint => 'Tipp: näher heran, gleichmäßiges Licht, keine Spiegelungen.';

  @override
  String get scienceRefsTitle => 'Wissenschaftliche Quellen';

  @override
  String get scienceRefsDisclaimer => 'Primärquellen zu drei Bereichen: Grenzen der Persönlichkeits-Graphologie, graphomotorische Marker in motorisch-kognitiven Kontexten und mögliche kleine Vorteile des expressiven Schreibens. Sie bestätigen weder Diagnosen noch individuelle psychologische Profile auf Grundlage einer einzelnen Probe.';

  @override
  String get openSource => 'Quelle öffnen';

  @override
  String get errorUnsupportedImageFormat => 'Nicht unterstütztes Bildformat.';

  @override
  String get errorImageTooSmall => 'Bild zu klein. Bitte näher und schärfer fotografieren.';

  @override
  String get errorNotEnoughHandwriting => 'Zu wenig Handschrift erkannt. Bitte mit besserem Bildausschnitt erneut versuchen.';

  @override
  String get errorHandwritingRequired => 'Fotografieren Sie einen handgeschriebenen Text und versuchen Sie es erneut.';

  @override
  String get tabShare => 'Teilen';

  @override
  String get legendTitle => 'Psychologische Ampel-Legende';

  @override
  String get legendBody => 'Grün: regelmäßigeres und weniger belastetes Muster.\nOrange: Variabilität und Spannung im Kontext lesen.\nRot: größere Diskontinuität oder grafische Belastung; keine Diagnose.';

  @override
  String get sharePanelText => 'Teilen über WhatsApp, Telegram, TikTok, Instagram, Facebook oder das Teilen-Menü des Systems.';

  @override
  String get openPrivacyDisclaimer => 'Datenschutz und Haftungsausschluss öffnen';

  @override
  String get policyTitle => 'Datenschutz und Haftungsausschluss';

  @override
  String get policyBody => 'Aktualisiert: 22. Dezember 2026\n\n1) Zweck und Rechtsgrundlage\nNur zu Bildungszwecken. Die Verarbeitung beruht auf ausdrücklicher Einwilligung (DSGVO Art. 6 Abs. 1 lit. a und ggf. Art. 9 Abs. 2 lit. a).\n\n2) Datenminimierung\nNur Live-Kamera. Kein Zugriff auf Galerie oder Dateien. Die Analyse erfolgt auf dem Gerät, temporäre Fotos werden nach bestem Bemühen gelöscht. Die Grundsätze der Datenminimierung und Zweckbindung werden angewendet (DSGVO Art. 5 und Art. 25).\n\n3) Grenzen des Profilings\nNutzen Sie diese App nicht für Entscheidungen zu Einstellung, Kredit, Versicherung, Recht oder anderen folgenreichen Bereichen. Keine Entscheidung darf ausschließlich auf dieser automatisierten Ausgabe beruhen (DSGVO Art. 22).\n\n4) Dritte und Zahlungen\nDie App zeigt keine Werbung und nutzt keine Werbe-IDs. Freiwillige Beiträge werden über Google Play Billing abgewickelt: Google kann Geräte- und Transaktionskennungen gemäß seiner eigenen Datenschutzerklärung verarbeiten. Ein Beitrag schaltet keine Funktionen frei.\n\n5) Transparenz\nNutzer werden darüber informiert, dass sie mit KI-generierten Inhalten interagieren (AI Act Art. 50, Transparenzgrundsatz).\n\n6) Grenzen verbotener Nutzung\nDie App darf nicht für manipulative oder schädliche Zwecke ähnlich einem Social Scoring verwendet werden (AI Act Art. 5, verbotene Praktiken).\n\n7) Rechte der Nutzer\nSie können Ihre Einwilligung jederzeit in diesem Bereich widerrufen. Informationspflichten und Rechte sind auch in der öffentlichen Datenschutzerklärung beschrieben (DSGVO Art. 13 und Art. 15–17).\n\n8) Medizinischer Hinweis\nEs wird keine medizinische oder klinische Diagnose gestellt. Ein rotes Ergebnis zeigt mögliche Risikomarker, keine bestätigte Störung.';

  @override
  String get withdrawConsent => 'Zustimmung widerrufen';

  @override
  String get keepDisabled => 'Deaktiviert lassen';

  @override
  String get accept => 'Akzeptieren';

  @override
  String get signalBalance => 'Gleichgewicht';

  @override
  String get signalVulnerability => 'Empfindlichkeit';

  @override
  String get signalPotentialPathology => 'Höhere Belastung';

  @override
  String get overallGreenTitle => 'GRÜNES PROFIL – Regelmäßigere Probe';

  @override
  String get overallOrangeTitle => 'ORANGES PROFIL – Variabilität und Spannung';

  @override
  String get overallRedTitle => 'ROTES PROFIL – Belastung oder Diskontinuität';

  @override
  String get whatsappLabel => 'WhatsApp';

  @override
  String get telegramLabel => 'Telegram';

  @override
  String get tiktokLabel => 'TikTok';

  @override
  String get instagramLabel => 'Instagram';

  @override
  String get facebookLabel => 'Facebook';

  @override
  String get moreLabel => 'Mehr';

  @override
  String homeIntro(Object price) {
    return 'Kostenlos und ohne Werbung: Der vollständige Bericht ist für alle da. Alle 3 Analysen können Sie freiwillig $price beitragen, um die Entwicklung zu unterstützen.';
  }

  @override
  String get trustNoAds => 'Keine Werbung';

  @override
  String get supportTooltip => 'App unterstützen';

  @override
  String get contributionTitle => 'HandwritingAnalysis unterstützen';

  @override
  String contributionBody(Object price) {
    return 'Die App ist kostenlos, werbefrei und vollständig freigeschaltet. Wenn sie Ihnen nützt, können Sie freiwillig $price beitragen. Der Beitrag ist optional und schaltet nichts zusätzlich frei.';
  }

  @override
  String contributionButton(Object price) {
    return '$price beitragen';
  }

  @override
  String get contributionNotNow => 'Nicht jetzt';

  @override
  String get contributionThanks => 'Vielen Dank für Ihre Unterstützung!';

  @override
  String get contributionUnavailable => 'Beiträge sind gerade nicht verfügbar. Bitte später erneut versuchen.';

  @override
  String get contributionPending => 'Zahlung ausstehend: Google Play bestätigt sie in Kürze.';

  @override
  String get tabSummary => 'Übersicht';

  @override
  String get tabDetails => 'Details';

  @override
  String get seeAllMetrics => 'Alle Messwerte ansehen';

  @override
  String get errorAnalysisFailed => 'Analyse fehlgeschlagen. Bitte das Foto erneut aufnehmen.';

  @override
  String get cameraUnavailable => 'Kamera nicht verfügbar. Prüfen Sie die Kameraberechtigung in den Systemeinstellungen.';

  @override
  String get linkOpenFailed => 'Der Link kann nicht geöffnet werden.';

  @override
  String get shareFailed => 'Teilen ist gerade nicht verfügbar.';
}
