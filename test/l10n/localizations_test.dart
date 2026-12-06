import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/l10n/app_localizations_fr.dart';

void main() {
  test('the version is written in the language of the application', () {
    expect(AppLocalizationsEn().aboutVersion('1.2.3', '45'), 'Version 1.2.3, build #45');
    expect(AppLocalizationsFr().aboutVersion('1.2.3', '45'), 'Version 1.2.3, build n° 45');
  });
}
