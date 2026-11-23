import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/game_engines/game_catalog.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/managers/games_manager.dart';
import 'package:scoring_pad/ui/screens/games_list_screen.dart';
import 'package:watch_it/watch_it.dart';

import '../../helpers/fakes.dart';

const _players = [GamePlayer(name: "toto", colorIndex: 0), GamePlayer(name: "titi", colorIndex: 1)];

StandardGame _game(int id) => (GameCatalog().getGameEngine(GameType.take5)!.createGame(_players) as StandardGame)
    .copyWith(startTime: DateTime.fromMillisecondsSinceEpoch(id), finished: true, currentRound: 1);

void main() {
  late FakeGamesRepository gamesRepository;
  late FakeCurrentGameRepository currentRepository;

  setUp(() async {
    await di.reset();
    gamesRepository = FakeGamesRepository();
    currentRepository = FakeCurrentGameRepository();
    for (final id in [1, 2, 3]) {
      await gamesRepository.saveGame(_game(id));
    }
    di.registerSingleton<GamesManager>(GamesManager(gamesRepository));
    di.registerSingleton<CurrentGameManager>(
      CurrentGameManager(currentRepository, gamesRepository, StartGame(currentRepository), ResumeGame(currentRepository)),
    );
  });

  tearDown(() => di.reset());

  Future<void> pumpScreen(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const GamesListScreen()),
        GoRoute(path: '/standard-end', builder: (_, _) => const Text('END SCREEN')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale('en'),
        localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('displays the games without error', (tester) async {
    await pumpScreen(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(ListTile), findsNWidgets(3));
  });

  testWidgets('swiping a game removes it, and it can be undone', (tester) async {
    await pumpScreen(tester);

    await tester.drag(find.byType(ListTile).first, const Offset(-600, 0));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('Game deleted'), findsOneWidget);
    expect(await gamesRepository.getAll(), hasLength(2));

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNWidgets(3));
    expect(await gamesRepository.getAll(), hasLength(3));
  });

  testWidgets('long press selects games and deletes them', (tester) async {
    await pumpScreen(tester);

    await tester.longPress(find.byType(ListTile).first);
    await tester.pumpAndSettle();
    expect(find.text('1 game selected'), findsOneWidget);

    await tester.tap(find.byType(ListTile).at(1));
    await tester.pumpAndSettle();
    expect(find.text('2 games selected'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('2 games deleted'), findsOneWidget);
    expect(await gamesRepository.getAll(), hasLength(1));
  });

  testWidgets('closing the selection keeps the games', (tester) async {
    await pumpScreen(tester);

    await tester.longPress(find.byType(ListTile).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.text('1 game selected'), findsNothing);
    expect(find.byType(ListTile), findsNWidgets(3));
    expect(await gamesRepository.getAll(), hasLength(3));
  });

  testWidgets('tapping a finished game opens its end screen', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();

    expect(find.text('END SCREEN'), findsOneWidget);
    expect(di<CurrentGameManager>().currentGame.value!.game!.isFinished(), isTrue);
    expect(currentRepository.state, isNull);
  });
}
