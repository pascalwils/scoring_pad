import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/settings/pref_locale.dart';

void main() {
  group('the language of the system', () {
    test('French, whatever the region and the separator', () {
      for (final name in ['fr', 'fr_FR', 'fr-CA', 'FR_be']) {
        expect(PrefLocale.fromLocaleName(name), PrefLocale.french, reason: name);
      }
    });

    test('English for the other languages, even when their name contains "fr"', () {
      for (final name in ['en_US', 'fy_NL', 'fro_FR', 'frr_DE', 'de_CH', 'en_FR', '']) {
        expect(PrefLocale.fromLocaleName(name), PrefLocale.english, reason: name);
      }
    });
  });

  group('the stored preference', () {
    test('is the index of the language', () {
      expect(PrefLocale.english.getId(), 0);
      expect(PrefLocale.french.getId(), 1);
      expect(PrefLocale.fromId(0), PrefLocale.english);
      expect(PrefLocale.fromId(1), PrefLocale.french);
    });

    test('falls back to English when there is no such language', () {
      expect(PrefLocale.fromId(null), PrefLocale.english);
      expect(PrefLocale.fromId(2), PrefLocale.english);
      expect(PrefLocale.fromId(-1), PrefLocale.english);
    });
  });

  test('each language is one of those of the application', () {
    for (final language in PrefLocale.values) {
      expect(AppLocalizations.supportedLocales, contains(language.getLocale()));
      expect(language.getLocale(), Locale(language.languageCode));
    }
  });
}
