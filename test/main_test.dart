import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/main.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/settings/pref_locale.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:watch_it/watch_it.dart';

import 'helpers/fakes.dart';

void main() {
  setUp(() async {
    await di.reset();
    final currentRepository = FakeCurrentGameRepository();
    di.registerSingleton<CurrentGameManager>(
      CurrentGameManager(
        currentRepository,
        FakeGamesRepository(),
        StartGame(currentRepository),
        ResumeGame(currentRepository),
      ),
    );
  });

  tearDown(() => di.reset());

  /// Pumps the application, and returns the title given to the system
  Future<String> pumpApp(WidgetTester tester, PrefLocale language) async {
    await tester.pumpWidget(
      PrefService(
        service: PrefServiceCache(
          defaults: {
            uiThemePrefKey: 'dark',
            uiColorPrefKey: 0xff2196f3,
            localePrefKey: language.getId(),
          },
        ),
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    final title = tester.widget<Title>(find.byType(Title)).title;
    // Disposing a command starts a short timer, that must expire before the end of the test
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 100));
    return title;
  }

  testWidgets('the title given to the system is in English', (tester) async {
    expect(await pumpApp(tester, PrefLocale.english), 'Scoring Pad');
  });

  testWidgets('the title given to the system is in French', (tester) async {
    expect(await pumpApp(tester, PrefLocale.french), 'Feuille de score');
  });
}
