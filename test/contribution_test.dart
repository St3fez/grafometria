import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:grafometria/src/features/analyzer/application/grafometry_analyzer.dart';
import 'package:grafometria/src/features/monetization/contribution_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ContributionPromptPolicy', () {
    test('asks after every third completed scan', () {
      final prompts = [
        for (var scans = 0; scans <= 10; scans++)
          if (ContributionPromptPolicy.shouldPromptAfter(scans)) scans,
      ];
      expect(prompts, [3, 6, 9]);
    });
  });

  group('ScanCounterStore', () {
    test('persists the completed scan count', () async {
      SharedPreferences.setMockInitialValues({});
      const store = ScanCounterStore();
      expect(await store.increment(), 1);
      expect(await store.increment(), 2);
      expect(await store.increment(), 3);
    });
  });

  group('AnalyzerRejection.fromError', () {
    test('recognizes known rejections', () {
      for (final rejection in AnalyzerRejection.values) {
        expect(
          AnalyzerRejection.fromError(FormatException(rejection.message)),
          rejection,
        );
      }
    });

    test('returns null for unexpected failures', () {
      expect(AnalyzerRejection.fromError(StateError('boom')), isNull);
      expect(
        AnalyzerRejection.fromError(const FormatException('other')),
        isNull,
      );
    });
  });

  test('every locale defines the same keys as English', () {
    Set<String> keysOf(String locale) {
      final json =
          jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
              as Map<String, dynamic>;
      return json.keys.where((key) => !key.startsWith('@')).toSet();
    }

    final english = keysOf('en');
    for (final locale in ['it', 'es', 'fr', 'de']) {
      final keys = keysOf(locale);
      expect(english.difference(keys), isEmpty, reason: 'missing in $locale');
      expect(keys.difference(english), isEmpty, reason: 'extra in $locale');
    }
  });
}
