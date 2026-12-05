import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/screens/skull_king/skull_king_end_screen.dart';
import 'package:scoring_pad/ui/screens/skull_king/skull_king_round_screen.dart';
import 'package:scoring_pad/ui/widgets/integer_field.dart';
import 'package:watch_it/watch_it.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/skull_king_games.dart';

typedef F = SkullKingRoundField;

const _rules2021 = SkullKingGameParameters(rules: SkullKingRules.since2021);

/// A widget test that disposes the screen before it ends: disposing a command starts a short timer,
/// that must expire before the end of the test.
void screenTest(String description, Future<void> Function(WidgetTester tester) body) {
  testWidgets(description, (tester) async {
    await body(tester);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 100));
  });
}

void main() {
  final tr = AppLocalizationsEn();
  late FakeCurrentGameRepository currentRepository;
  late FakeGamesRepository gamesRepository;
  late CurrentGameManager manager;

  setUp(() async {
    await di.reset();
    currentRepository = FakeCurrentGameRepository();
    gamesRepository = FakeGamesRepository();
    manager = CurrentGameManager(
      currentRepository,
      gamesRepository,
      StartGame(currentRepository),
      ResumeGame(currentRepository),
    );
    di.registerSingleton<CurrentGameManager>(manager);
  });

  tearDown(() => di.reset());

  Future<void> pumpScreen(WidgetTester tester, {required String location}) async {
    // The test font is much wider than a real one: use a wide screen so that texts do not overflow
    tester.view.physicalSize = const Size(2400, 4800);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('HOME')),
        GoRoute(path: '/skull-king-round', builder: (_, _) => const SkullKingRoundScreen()),
        GoRoute(path: '/skull-king-end', builder: (_, _) => const SkullKingEndScreen()),
      ],
    );
    await tester.pumpWidget(
      PrefService(
        service: PrefServiceCache(defaults: {skEmojiForBonusTypesPrefKey: false, graphCurveShapePrefKey: 'curved'}),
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

  Future<void> startGame(WidgetTester tester, SkullKingGame game) async {
    // The game in progress, as the app has just loaded or started it
    manager.currentGame.value = ResumeGame(currentRepository).buildState(game);
    await currentRepository.save(manager.currentGame.value!);
    await pumpScreen(tester, location: '/skull-king-round');
  }

  group('round screen', () {
    screenTest('shows the first round', (tester) async {
      await startGame(tester, newSkullKingGame(parameters: _rules2021));

      expect(tester.takeException(), isNull);
      expect(find.text('Round 1/10'), findsOneWidget);
      expect(find.text('Card: 1'), findsOneWidget);
      expect(find.text('Tricks: 0'), findsOneWidget);
      for (final name in ['toto', 'titi', 'tata']) {
        expect(find.text(name), findsOneWidget);
      }
      // Not the last round: there is a next round, and the game can not be ended yet
      expect(find.byIcon(Icons.navigate_next), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);
    });

    screenTest('the score of a player follows his bid and his tricks', (tester) async {
      await startGame(tester, newSkullKingGame(parameters: _rules2021));

      await tester.tap(find.byIcon(Icons.add).at(0)); // toto bids 1
      await tester.pumpAndSettle();
      expect(find.text('Tricks: 0'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.add).at(1)); // toto takes 1 trick
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Tricks: 1'), findsOneWidget);
      expect(find.text('20'), findsOneWidget);
      // And it has been saved
      final saved = currentRepository.state!.game as SkullKingGame;
      expect(saved.playerGames[0].rounds[0].getValue(F.won), 1);
    });

    screenTest('shows the total of the game of each player, centered between his name and the score of the round', (
      tester,
    ) async {
      var game = newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 1);
      game = withRound(game, 0, 0, skullKingRound(bids: 1, won: 1)); // toto: 20 in the first round
      game = withRound(game, 0, 1, skullKingRound(bids: 2)); // and -20 so far in the second one
      await startGame(tester, game);

      Finder tileOf(String name) => find.ancestor(of: find.text(name), matching: find.byType(ListTile));
      Finder inTile(String name, String text) => find.descendant(of: tileOf(name), matching: find.text(text));

      // Total of the game before the current round, then score of the current round, both with their unit
      expect(inTile('toto', '20'), findsOneWidget);
      expect(inTile('toto', '-20'), findsOneWidget);
      expect(inTile('toto', 'pts'), findsNWidgets(2));
      // The others bid 0 and took no trick: 10 points for the first round, 20 for the second one
      expect(inTile('titi', '10'), findsOneWidget);
      expect(inTile('titi', '20'), findsOneWidget);

      // The total is between the name and the score of the round...
      final name = tester.getCenter(find.text('toto')).dx;
      final round = tester.getCenter(inTile('toto', '-20')).dx;
      final totalLine = find.ancestor(of: inTile('toto', '20'), matching: find.byType(Row)).first;
      final total = tester.getCenter(totalLine).dx;
      expect(name < total && total < round, isTrue);
      // ... and centered in the width of the tile
      final title = find.ancestor(of: find.text('toto'), matching: find.byType(Stack)).first;
      expect(total, closeTo(tester.getCenter(title).dx, 1));
    });

    screenTest('starts the next round', (tester) async {
      await startGame(tester, newSkullKingGame(parameters: _rules2021));
      await tester.tap(find.byIcon(Icons.add).at(0));
      await tester.tap(find.byIcon(Icons.add).at(1));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.navigate_next));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, tr.nextRound));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Round 2/10'), findsOneWidget);
      expect(find.text('Cards: 2'), findsOneWidget);
      // The score of the first round is now in the total, and the round can be edited
      expect(find.byIcon(Icons.undo), findsOneWidget);
    });

    screenTest('on the last round the game can only be ended', (tester) async {
      await startGame(tester, newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 9));

      expect(find.text('Round 10/10'), findsOneWidget);
      expect(find.byIcon(Icons.navigate_next), findsNothing);
      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    screenTest('ending the last round shows the scoreboard, with the winner', (tester) async {
      var game = newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 9);
      // Nobody scored before, so the others get 100 points for a round of 10 cards with a bid of 0 and no trick
      game = withRound(game, 1, 9, skullKingRound(bids: 10, won: 10)); // titi: 200 points
      await startGame(tester, game);

      await tester.tap(find.byIcon(Icons.check));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(SkullKingEndScreen), findsOneWidget);
      expect(find.text(tr.skEndMessage('titi')), findsOneWidget);
      final saved = (await gamesRepository.getAll()).single as SkullKingGame;
      expect(saved.finished, isTrue);
      expect(saved.currentRound, 10);
      expect(currentRepository.state, isNull);
    });

    screenTest('the scoreboard page and the rules page show without error', (tester) async {
      await startGame(tester, newSkullKingGame(parameters: _rules2021));

      await tester.tap(find.text(tr.scoreboard));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text(tr.rules));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.textContaining('Skull King Rules since 2021'), findsOneWidget);
    });

    screenTest('the cards of the 2025 expansion pack are only offered with the expansion pack', (tester) async {
      final expansionTexts = [
        tr.skExpansion7sCaptured,
        tr.skExpansion8sCaptured,
        tr.skFirstMateCaptured,
        tr.skSeaMonstersCaptured,
      ];

      await startGame(tester, newSkullKingGame(parameters: _rules2021));
      await tester.tap(find.text(tr.skBonusPoints).first);
      await tester.pumpAndSettle();
      expect(find.text(tr.skMermaidsCaptured), findsWidgets);
      for (final text in expansionTexts) {
        expect(find.text(text), findsNothing, reason: text);
      }

      await startGame(
        tester,
        newSkullKingGame(parameters: _rules2021.copyWith(expansionPack2025: true)),
      );
      await tester.tap(find.text(tr.skBonusPoints).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      for (final text in expansionTexts) {
        expect(find.text(text), findsWidgets, reason: text);
      }
    });

    screenTest('Mary Thorne, the seventh pirate, is only captured with the 2025 expansion pack', (tester) async {
      Future<int> maxPirates(SkullKingGameParameters parameters) async {
        await startGame(tester, newSkullKingGame(parameters: parameters));
        await tester.tap(find.text(tr.skBonusPoints).first);
        await tester.pumpAndSettle();
        return tester.widget<IntegerField>(find.widgetWithText(IntegerField, tr.skPiratesCaptured).first).maxValue;
      }

      expect(await maxPirates(_rules2021), 6);
      expect(await maxPirates(_rules2021.copyWith(expansionPack2025: true)), 7);
    });

    screenTest('the score includes the cards of the 2025 expansion pack', (tester) async {
      final game = withRound(
        newSkullKingGame(parameters: _rules2021.copyWith(expansionPack2025: true)),
        0,
        0,
        skullKingRound(bids: 1, won: 1, others: {F.firstMate: 1, F.expansion8: 1}),
      );
      await startGame(tester, game);

      expect(tester.takeException(), isNull);
      // 20 for the bid, 30 for the first mate and 5 for the 8
      expect(find.text('55'), findsOneWidget);
    });

    screenTest('the rascal options are only offered when they apply', (tester) async {
      await startGame(
        tester,
        newSkullKingGame(
          parameters: const SkullKingGameParameters(
            rules: SkullKingRules.since2021,
            rascalScore: true,
            rascalCannonball: true,
          ),
        ),
      );

      expect(find.text(tr.skCannonball), findsNWidgets(3));
      await tester.tap(find.text(tr.skCannonball).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final saved = currentRepository.state!.game as SkullKingGame;
      expect(saved.playerGames[0].rounds[0].cannonball, isTrue);
    });
  });

  group('end screen', () {
    screenTest('shows the scores of a finished game viewed from the history', (tester) async {
      var game = newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 2, finished: true);
      game = withRound(game, 2, 0, skullKingRound(bids: 1, won: 1));
      game = withRound(game, 2, 1, skullKingRound(bids: 2, won: 2));
      await manager.viewFinishedGame(game);
      await pumpScreen(tester, location: '/skull-king-end');

      expect(tester.takeException(), isNull);
      expect(find.text(tr.skEndMessage('tata')), findsOneWidget);
      expect(find.text('60'), findsWidgets); // the score of the winner, and the axis of the graph
      // The two rounds can be edited
      expect(find.byIcon(Icons.undo), findsOneWidget);
      expect(find.byIcon(Icons.share), findsOneWidget);
    });

    screenTest('the players that are tied are all captains of the 7 Seas', (tester) async {
      // Nobody bid nor took a trick: everybody scores the same
      var game = newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 1, finished: true);
      await manager.viewFinishedGame(game);
      await pumpScreen(tester, location: '/skull-king-end');

      expect(find.text(tr.skTiedEndMessage('toto, titi and tata')), findsOneWidget);

      // Two players are tied, the third one is behind
      game = withRound(game, 2, 0, skullKingRound(bids: 1));
      await manager.viewFinishedGame(game);
      await tester.pumpAndSettle();

      expect(find.text(tr.skTiedEndMessage('toto and titi')), findsOneWidget);
      expect(find.textContaining('tata and'), findsNothing);
    });

    screenTest('closing goes back home', (tester) async {
      await manager.viewFinishedGame(newSkullKingGame().copyWith(currentRound: 1, finished: true));
      await pumpScreen(tester, location: '/skull-king-end');

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(find.text('HOME'), findsOneWidget);
    });
  });
}
