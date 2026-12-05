import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/game_engines/game_catalog.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_end_screen.dart';
import 'package:watch_it/watch_it.dart';

import '../../../helpers/fakes.dart';

const _players = [
  GamePlayer(name: "toto", colorIndex: 0),
  GamePlayer(name: "titi", colorIndex: 1),
  GamePlayer(name: "tata", colorIndex: 2),
];

/// A finished game of Take 5, where the lowest score wins
StandardGame _game(List<int> scores) =>
    (GameCatalog().getGameEngine(GameType.take5)!.createGame(_players) as StandardGame).copyWith(
      finished: true,
      currentRound: 1,
      rounds: [
        for (final score in scores) [score],
      ],
    );

void main() {
  final tr = AppLocalizationsEn();
  late CurrentGameManager manager;

  setUp(() async {
    await di.reset();
    final currentRepository = FakeCurrentGameRepository();
    manager = CurrentGameManager(
      currentRepository,
      FakeGamesRepository(),
      StartGame(currentRepository),
      ResumeGame(currentRepository),
    );
    di.registerSingleton<CurrentGameManager>(manager);
  });

  tearDown(() => di.reset());

  Future<void> pumpEndScreen(WidgetTester tester, StandardGame game) async {
    tester.view.physicalSize = const Size(2400, 4800);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await manager.viewFinishedGame(game);
    final router = GoRouter(
      initialLocation: '/standard-end',
      routes: [GoRoute(path: '/standard-end', builder: (_, _) => const StandardGameEndScreen())],
    );
    await tester.pumpWidget(
      PrefService(
        service: PrefServiceCache(defaults: {graphCurveShapePrefKey: 'curved'}),
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('en'),
          localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the only winner', (tester) async {
    await pumpEndScreen(tester, _game([12, 30, 7]));

    expect(tester.takeException(), isNull);
    expect(find.text(tr.winnerMessage('tata')), findsOneWidget);
  });

  testWidgets('shows the players that are tied for the win', (tester) async {
    await pumpEndScreen(tester, _game([7, 30, 7]));

    expect(find.text(tr.tiedWinnersMessage('toto and tata')), findsOneWidget);
  });

  testWidgets('shows everybody when everybody is tied', (tester) async {
    await pumpEndScreen(tester, _game([10, 10, 10]));

    expect(find.text(tr.tiedWinnersMessage('toto, titi and tata')), findsOneWidget);
  });
}
