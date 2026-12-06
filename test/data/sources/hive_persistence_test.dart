import 'package:scoring_pad/game_engines/game_params.dart';
import 'package:scoring_pad/game_engines/take5_game_engine.dart';

import 'dart:io';

import 'package:command_it/command_it.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:scoring_pad/common/pair.dart';
import 'package:scoring_pad/data/models/game.dart';
import 'package:scoring_pad/data/models/game_state.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_mode.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/data/repositories/current_game_repository_impl.dart';
import 'package:scoring_pad/data/repositories/favorites_repository_impl.dart';
import 'package:scoring_pad/data/repositories/games_repository_impl.dart';
import 'package:scoring_pad/data/repositories/players_repository_impl.dart';
import 'package:scoring_pad/data/sources/datasource.dart';
import 'package:scoring_pad/data/sources/hive_registrar.g.dart';

import '../../helpers/skull_king_games.dart';

typedef F = SkullKingRoundField;

void main() {
  late Directory directory;

  setUpAll(() async {
    directory = Directory.systemTemp.createTempSync('scoring_pad_hive_test');
    Hive.init(directory.path);
    Hive.registerAdapters();
  });

  setUp(() async {
    await Hive.openBox(gamesBoxName);
    await Hive.openBox(currentGameBoxName);
    await Hive.openBox(favoriteBoxName);
    await Hive.openBox(playerBoxName);
    await Hive.box(gamesBoxName).clear();
    await Hive.box(currentGameBoxName).clear();
    await Hive.box(favoriteBoxName).clear();
    await Hive.box(playerBoxName).clear();
  });

  tearDown(() => Hive.close());

  tearDownAll(() => directory.deleteSync(recursive: true));

  SkullKingGame playedSkullKingGame() {
    var game = newSkullKingGame(
      parameters: const SkullKingGameParameters(
        mode: SkullKingGameMode.evenKeeled,
        rules: SkullKingRules.since2021,
        lootCardsPresent: true,
        advancedPirateAbilitiesEnabled: true,
        freeAdjustmentEnabled: true,
        rascalScore: true,
        rascalCannonball: true,
      ),
    );
    game = withRound(
      game,
      0,
      0,
      skullKingRound(bids: 2, won: 2, cannonball: true, others: {F.skullKing: 1, F.adjustment: -20}),
    );
    game = withRound(game, 1, 1, skullKingRound(bids: 1, won: 3, cannonball: false, others: {F.rascalBid: 10}));
    return game.copyWith(currentRound: 2);
  }

  /// Closes the boxes and opens them again: what is read comes from the disk
  Future<void> reopenBoxes() async {
    await Hive.close();
    await Hive.openBox(gamesBoxName);
    await Hive.openBox(currentGameBoxName);
    await Hive.openBox(favoriteBoxName);
    await Hive.openBox(playerBoxName);
  }

  test('a Skull King game survives a restart of the application', () async {
    final game = playedSkullKingGame();
    final repository = GamesRepositoryImpl();
    await repository.saveGame(game);
    await reopenBoxes();

    final read = (await repository.getAll()).single as SkullKingGame;

    expect(read.players, game.players);
    expect(read.currentRound, 2);
    expect(read.finished, isFalse);
    expect(read.startTime, game.startTime);
    expect(read.parameters, game.parameters);
    expect(read.playerGames, game.playerGames);
    expect(read.playerGames[0].rounds[0].fields, {F.bids: 2, F.won: 2, F.skullKing: 1, F.adjustment: -20});
    expect(read.playerGames[0].rounds[0].cannonball, isTrue);
    expect(read.playerGames[1].rounds[1].cannonball, isFalse);
    expect(read.playerGames[2].rounds[0].cannonball, isNull);
  });

  test('the current game survives a restart of the application', () async {
    final game = playedSkullKingGame();
    final repository = CurrentGameRepositoryImpl();
    await repository.save(GameState(gameType: GameType.skullking, players: game.players, game: game));
    await reopenBoxes();

    final read = (await repository.get())!;

    expect(read.gameType, GameType.skullking);
    expect(read.players, game.players);
    expect((read.game as SkullKingGame).playerGames, game.playerGames);
  });

  test('a standard game survives a restart of the application', () async {
    final game = Take5GameEngine()
        .createGame(GameParams(players: skullKingPlayers))
        .copyWith(
          currentRound: 1,
          finished: true,
          rounds: [
            [3, 4],
            [0, 6],
            [1, 2],
          ],
        );
    final repository = GamesRepositoryImpl();
    await repository.saveGame(game);
    await reopenBoxes();

    final read = (await repository.getAll()).single as StandardGame;

    expect(read.rounds, game.rounds);
    expect(read.finished, isTrue);
    expect(read.type, GameType.take5);
    expect(read.parameters, game.parameters);
  });

  test('a value that is not a game does not prevent from reading the games', () async {
    final repository = GamesRepositoryImpl();
    await repository.saveGame(newSkullKingGame(startTimeMillis: 1000));
    await Hive.box(gamesBoxName).put('corrupted', 'not a game');

    expect((await repository.getAll()).map((g) => g.getKey()), ['1000']);
  });

  test('games are listed from the most recent, removed and restored', () async {
    final repository = GamesRepositoryImpl();
    for (final id in [3000, 1000, 2000]) {
      await repository.saveGame(newSkullKingGame(startTimeMillis: id));
    }
    expect((await repository.getAll()).map((g) => g.getKey()), ['3000', '2000', '1000']);

    final undoStack = UndoStack<List<Game>>();
    await repository.removeGames([newSkullKingGame(startTimeMillis: 2000)], undoStack);
    expect((await repository.getAll()).map((g) => g.getKey()), ['3000', '1000']);

    await repository.undoRemove(undoStack, null);
    expect((await repository.getAll()).map((g) => g.getKey()), ['3000', '2000', '1000']);
  });

  test('the favorites survive a restart of the application', () async {
    final repository = FavoritesRepositoryImpl();
    await repository.toggle(GameType.skullking);
    await repository.toggle(GameType.hilo);
    await repository.toggle(GameType.take5);
    await repository.toggle(GameType.hilo); // removed
    await reopenBoxes();

    final favorites = await repository.getAll();

    expect(favorites.entries, unorderedEquals([GameType.skullking, GameType.take5]));
  });

  test('a favorite game that does not exist anymore is ignored', () async {
    await Hive.box(favoriteBoxName).put(123456789, 0);
    await FavoritesRepositoryImpl().toggle(GameType.papayoo);
    await reopenBoxes();

    final favorites = await FavoritesRepositoryImpl().getAll();

    expect(favorites.entries, [GameType.papayoo]);
  });

  test('the players survive a restart of the application, with a renamed one', () async {
    final repository = PlayersRepositoryImpl();
    await repository.add(const Player(name: "John"));
    await repository.add(const Player(name: "Jane"));
    await repository.add(const Player(name: "Jim"));
    await repository.remove(const Player(name: "Jim"));
    await repository.rename(Pair(const Player(name: "John"), const Player(name: "Johnny")));
    await reopenBoxes();

    final players = await repository.getAll();

    expect(players.map((p) => p.name), unorderedEquals(["Johnny", "Jane"]));
  });

  test('renaming a player keeps him when the new name is the same', () async {
    final repository = PlayersRepositoryImpl();
    await repository.add(const Player(name: "John"));

    await repository.rename(Pair(const Player(name: "John"), const Player(name: "John")));

    expect((await repository.getAll()).map((p) => p.name), ["John"]);
  });
}
