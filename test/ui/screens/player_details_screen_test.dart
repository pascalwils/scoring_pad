import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/use_cases/compute_player_statistics.dart';
import 'package:scoring_pad/domain/use_cases/rename_player.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/game_engines/game_catalog.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/managers/player_manager.dart';
import 'package:scoring_pad/ui/screens/players/player_details_screen.dart';
import 'package:watch_it/watch_it.dart';

import '../../helpers/fakes.dart';

void main() {
  late FakePlayersRepository players;
  late FakeGamesRepository games;

  setUp(() async {
    await di.reset();
    players = FakePlayersRepository();
    games = FakeGamesRepository();
    final currentRepository = FakeCurrentGameRepository();
    for (final name in ["John", "Jane"]) {
      await players.add(Player(name: name));
    }
    await games.saveGame(
      (GameCatalog().getGameEngine(GameType.take5)!.createGame([
                const GamePlayer(name: "John", colorIndex: 0),
                const GamePlayer(name: "Jane", colorIndex: 1),
              ])
              as StandardGame)
          .copyWith(finished: true, currentRound: 1),
    );
    di.registerSingleton<CurrentGameManager>(
      CurrentGameManager(currentRepository, games, StartGame(currentRepository), ResumeGame(currentRepository)),
    );
    final manager = PlayerManager(players, ComputePlayerStatistics(games), RenamePlayer(players, games));
    await manager.loadAll.runAsync();
    di.registerSingleton<PlayerManager>(manager);
  });

  tearDown(() => di.reset());

  Future<void> pumpScreen(WidgetTester tester, String name) async {
    final router = GoRouter(
      initialLocation: '/players-list/player-details/${Uri.encodeComponent(name)}',
      routes: [
        GoRoute(
          path: '/players-list/player-details/:player',
          builder: (_, state) => PlayerDetailsScreen(playerName: state.pathParameters['player']!),
        ),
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

  Future<void> rename(WidgetTester tester, String newName) async {
    await tester.tap(find.byIcon(Icons.edit));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), newName);
    await tester.pumpAndSettle();
  }

  testWidgets('renaming a player updates the screen, the players list and the history', (tester) async {
    await pumpScreen(tester, "John");
    expect(find.text("John"), findsOneWidget);

    await rename(tester, "  Johnny ");
    await tester.tap(find.text("Update"));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text("Johnny"), findsOneWidget);
    expect(find.text("John"), findsNothing);
    expect((await players.getAll()).map((p) => p.name), unorderedEquals(["Johnny", "Jane"]));
    expect((await games.getAll()).single.getPlayers().map((p) => p.name), ["Johnny", "Jane"]);
    // The statistics are still found with the new name
    expect(find.text("Take5!"), findsOneWidget);
    expect(find.text("This player has not played a game yet."), findsNothing);
  });

  testWidgets('a name used by another player cannot be validated', (tester) async {
    await pumpScreen(tester, "John");

    await rename(tester, "jane");

    final updateButton = tester.widget<ButtonStyleButton>(find.ancestor(
      of: find.text("Update"),
      matching: find.bySubtype<ButtonStyleButton>(),
    ));
    expect(updateButton.onPressed, isNull);
  });

  testWidgets('the case of a name can be changed', (tester) async {
    await pumpScreen(tester, "John");

    await rename(tester, "JOHN");
    await tester.tap(find.text("Update"));
    await tester.pumpAndSettle();

    expect(find.text("JOHN"), findsOneWidget);
    expect((await players.getAll()).map((p) => p.name), unorderedEquals(["JOHN", "Jane"]));
  });
}
