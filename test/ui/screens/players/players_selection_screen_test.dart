// shared_preferences is only used to give the preferences a store in the tests
// ignore_for_file: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_mode.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/domain/use_cases/compute_player_statistics.dart';
import 'package:scoring_pad/domain/use_cases/rename_player.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/managers/player_manager.dart';
import 'package:scoring_pad/ui/screens/players/players_selection_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:watch_it/watch_it.dart';

import '../../../helpers/fakes.dart';

void main() {
  final tr = AppLocalizationsEn();
  late FakeCurrentGameRepository currentRepository;
  late PrefServiceShared prefs;

  Future<void> setUpPreferences({String rules = 'since2021', String mode = 'regular'}) async {
    SharedPreferences.setMockInitialValues({});
    prefs = await PrefServiceShared.init(
      defaults: {
        skRulesPrefKey: rules,
        skModePrefKey: mode,
        skLootCardsPrefKey: false,
        skAdvancedPiratesPrefKey: false,
        skFreeAdjustmentPrefKey: false,
        skRascalScoreModePrefKey: false,
        skRascalCannonballPrefKey: false,
        sk2025ExpansionPackPrefKey: false,
      },
    );
    di.registerSingleton<PrefServiceShared>(prefs);
  }

  setUp(() async {
    await di.reset();
    currentRepository = FakeCurrentGameRepository();
    final games = FakeGamesRepository();
    final players = FakePlayersRepository();
    for (int i = 1; i <= 9; i++) {
      await players.add(Player(name: 'p$i'));
    }
    di.registerSingleton<PlayerManager>(
      PlayerManager(players, ComputePlayerStatistics(games), RenamePlayer(players, games)),
    );
    di.registerSingleton<CurrentGameManager>(
      CurrentGameManager(currentRepository, games, StartGame(currentRepository), ResumeGame(currentRepository)),
    );
  });

  tearDown(() => di.reset());

  /// Opens the screen to select the players of a game, then selects [nbPlayers] players
  Future<void> selectPlayers(WidgetTester tester, int nbPlayers, {GameType gameType = GameType.skullking}) async {
    // The test font is much wider than a real one: use a wide screen so that texts do not overflow
    tester.view.physicalSize = const Size(2400, 4800);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/select',
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('HOME')),
        GoRoute(path: '/skull-king-round', builder: (_, _) => const Text('ROUND')),
        GoRoute(path: '/standard-round', builder: (_, _) => const Text('ROUND')),
        GoRoute(
          path: '/select',
          builder: (_, _) =>
              PlayersSelectionScreen(gameType: gameType, minPlayers: 2, maxPlayers: 20),
        ),
      ],
    );
    await tester.pumpWidget(
      PrefService(
        service: prefs,
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('en'),
          localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (int i = 1; i <= nbPlayers; i++) {
      await tester.tap(find.text('p$i'));
      await tester.pumpAndSettle();
    }
  }

  Finder dialog() => find.byType(AlertDialog);

  Finder inDialog(Finder finder) => find.descendant(of: dialog(), matching: finder);

  /// The number shown by the dialog
  int maxCards(WidgetTester tester) {
    final texts = tester.widgetList<Text>(inDialog(find.byType(Text))).map((it) => int.tryParse(it.data ?? ''));
    return texts.whereType<int>().single;
  }

  Future<void> validatePlayers(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.check));
    await tester.pumpAndSettle();
  }

  Future<void> tapInDialog(WidgetTester tester, Finder finder) async {
    await tester.tap(inDialog(finder));
    await tester.pumpAndSettle();
  }

  SkullKingGame startedGame() => currentRepository.state!.game as SkullKingGame;

  /// A widget test that disposes the screen before it ends, as disposing a command starts a short timer
  void screenTest(String description, Future<void> Function(WidgetTester tester) body) {
    testWidgets(description, (tester) async {
      await body(tester);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 100));
    });
  }

  group('maximum number of cards of Skull King', () {
    screenTest('is not asked with six players or less: the game starts', (tester) async {
      await setUpPreferences();
      await selectPlayers(tester, 6);
      expect(find.text(tr.skMaxNbCards), findsNothing);

      await validatePlayers(tester);

      expect(tester.takeException(), isNull);
      expect(dialog(), findsNothing);
      expect(find.text('ROUND'), findsOneWidget);
      expect(startedGame().parameters.maxNbCards, 10);
    });

    screenTest('is asked after the selection of the players, with seven players or more', (tester) async {
      await setUpPreferences();
      await selectPlayers(tester, 7);
      // Nothing about it on the screen that selects the players
      expect(find.text(tr.skMaxNbCards), findsNothing);

      await validatePlayers(tester);

      expect(dialog(), findsOneWidget);
      expect(inDialog(find.text(tr.skMaxNbCards)), findsOneWidget);
      expect(find.text('ROUND'), findsNothing);
      // Seven players can still be dealt ten cards
      expect(maxCards(tester), 10);
    });

    screenTest('proposes nine cards with eight players, and the chosen number is the one of the game', (tester) async {
      await setUpPreferences();
      await selectPlayers(tester, 8);
      await validatePlayers(tester);
      expect(maxCards(tester), 9);

      await tapInDialog(tester, find.byIcon(Icons.remove));
      await tapInDialog(tester, find.byIcon(Icons.remove));
      expect(maxCards(tester), 7);
      await tapInDialog(tester, find.text(tr.ok));

      expect(dialog(), findsNothing);
      expect(find.text('ROUND'), findsOneWidget);
      final game = startedGame();
      expect(game.players.length, 8);
      expect(game.parameters.maxNbCards, 7);
      expect(game.nbCards(roundIndex: 9), 7);
      expect(game.nbCards(roundIndex: 3), 4);
    });

    screenTest('can not be more than ten, nor less than one', (tester) async {
      await setUpPreferences();
      await selectPlayers(tester, 7);
      await validatePlayers(tester);
      IconButton button(IconData icon) => tester.widget(inDialog(find.widgetWithIcon(IconButton, icon)));

      expect(button(Icons.add).onPressed, isNull);
      for (int i = 0; i < 9; i++) {
        await tapInDialog(tester, find.byIcon(Icons.remove));
      }
      expect(maxCards(tester), 1);
      expect(button(Icons.remove).onPressed, isNull);
    });

    screenTest('can not be more than the highest number of cards of the mode', (tester) async {
      await setUpPreferences(mode: SkullKingGameMode.whirlpool.name);
      await selectPlayers(tester, 7);
      await validatePlayers(tester);

      expect(maxCards(tester), 9);
      expect(tester.widget<IconButton>(inDialog(find.widgetWithIcon(IconButton, Icons.add))).onPressed, isNull);
    });

    screenTest('giving up does not start the game', (tester) async {
      await setUpPreferences();
      await selectPlayers(tester, 8);
      await validatePlayers(tester);

      await tapInDialog(tester, find.text(tr.cancel));

      expect(dialog(), findsNothing);
      expect(find.text('ROUND'), findsNothing);
      expect(currentRepository.state, isNull);
      // The players are still selected, and the game can be started after all
      await validatePlayers(tester);
      await tapInDialog(tester, find.text(tr.ok));
      expect(startedGame().players.length, 8);
    });

    screenTest('is not asked with the rules before 2021', (tester) async {
      await setUpPreferences(rules: SkullKingRules.initial.name);
      await selectPlayers(tester, 7);

      await validatePlayers(tester);

      expect(dialog(), findsNothing);
      expect(startedGame().parameters.maxNbCards, 10);
    });

    screenTest('is not asked in the mode with five cards in every round', (tester) async {
      await setUpPreferences(mode: SkullKingGameMode.swiftNSalty.name);
      await selectPlayers(tester, 8);

      await validatePlayers(tester);

      expect(dialog(), findsNothing);
      expect(find.text('ROUND'), findsOneWidget);
    });
  });

  screenTest('nothing is asked for the games without cards, whatever the number of players', (tester) async {
    await setUpPreferences();
    await selectPlayers(tester, 7, gameType: GameType.take5);

    await validatePlayers(tester);

    expect(tester.takeException(), isNull);
    expect(dialog(), findsNothing);
    expect(find.text('ROUND'), findsOneWidget);
    expect(currentRepository.state!.players.length, 7);
  });
}
