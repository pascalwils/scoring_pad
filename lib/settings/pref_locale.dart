import 'package:universal_io/io.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import '../l10n/app_localizations.dart';
import 'pref_keys.dart';

/// The languages of the interface. The preference stores the index of the language: do not reorder the values.
enum PrefLocale {
  english('en'),
  french('fr');

  const PrefLocale(this.languageCode);

  final String languageCode;

  static PrefLocale fromPreferences(BuildContext context) {
    final index = PrefService.of(context).get<int>(localePrefKey);
    return fromId(index);
  }

  /// The language of this index, English when there is none
  static PrefLocale fromId(int? index) =>
      index != null && index >= 0 && index < PrefLocale.values.length ? PrefLocale.values[index] : PrefLocale.english;

  static PrefLocale fromCurrentLocale() => fromLocaleName(Platform.localeName);

  /// The language of a locale name of the system ("fr_FR", "fr-CA", "fr"), English when it is not supported
  static PrefLocale fromLocaleName(String localeName) {
    final languageCode = localeName.split(RegExp('[_-]')).first.toLowerCase();
    return PrefLocale.values.where((it) => it.languageCode == languageCode).firstOrNull ?? PrefLocale.english;
  }

  Locale getLocale() => AppLocalizations.supportedLocales.firstWhere((it) => it.languageCode == languageCode);

  String getTranslation(AppLocalizations loc) {
    switch (this) {
      case PrefLocale.english:
        return loc.languageEnglish;
      case PrefLocale.french:
        return loc.languageFrench;
    }
  }

  int getId() {
    return PrefLocale.values.indexOf(this);
  }
}
