import 'dart:async';

import 'package:command_it/command_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:watch_it/watch_it.dart';

import '../../common/logger.dart';
import '../../common/pair.dart';
import '../../domain/repositories/games_repository.dart';
import '../sources/datasource.dart';
import '../models/game.dart';
import '../models/player.dart';

class GamesRepositoryImpl extends GamesRepository {
  @override
  Future<List<Game>> getAll() async {
    talker.debug("Load games list.");
    final box = Hive.box(gamesBoxName);
    final keys = box.keys.toList();
    talker.debug("Games keys : $keys");
    final games = _readGames(box);
    // Most recent games first
    games.sort((a, b) => b.compareTo(a));
    return games;
  }

  /// The games of the box. A value that is not a game must not prevent from reading the others.
  List<Game> _readGames(Box box) {
    final games = <Game>[];
    for (final value in box.values) {
      if (value is Game) {
        games.add(value);
      } else {
        talker.warning("Unexpected value of type ${value.runtimeType} ignored in the games.");
      }
    }
    return games;
  }

  @override
  Future<void> saveGame(Game game) async {
    talker.debug("Save game");
    final key = game.getKey();
    final box = Hive.box(gamesBoxName);
    await box.put(key, game);
    talker.debug("Game has been saved.");
  }

  @override
  Future<void> renamePlayer(Pair<Player> pairOfPlayers) async {
    List<Game> renamedGames = List.empty(growable: true);
    final box = Hive.box(gamesBoxName);
    for (final game in _readGames(box)) {
      if (game.getPlayers().contains(pairOfPlayers.first)) {
        Game newGame = game.renamePlayers(
          game
              .getPlayers()
              .map((it) => it.name == pairOfPlayers.first.name ? Player(name: pairOfPlayers.second.name) : it)
              .toList(),
        );
        renamedGames.add(newGame);
      }
    }

    for (final Game game in renamedGames) {
      await box.put(game.getKey(), game);
    }
  }

  @override
  Future<void> removeGames(List<Game> gamesToRemove, UndoStack<List<Game>> undoStack) async {
    List<Game> removedGames = List.empty(growable: true);
    final box = Hive.box(gamesBoxName);
    for (Game g in gamesToRemove) {
      try {
        await box.delete(g.getKey());
        removedGames.add(g);
      } catch (e) {
        talker.error("Unable to remove game ${g.getKey()} of type ${g.getGameType()} from database", e);
      }
    }
    if (removedGames.isNotEmpty) {
      undoStack.push(removedGames);
    }
    talker.debug("${removedGames.length} game(s) has(ve) been removed");
  }

  @override
  FutureOr<void> undoRemove(UndoStack<List<Game>> undoStack, Object? reason) async {
    if (undoStack.isEmpty) {
      return;
    }
    List<Game> removedGames = undoStack.pop();
    if (removedGames.isNotEmpty) {
      final box = Hive.box(gamesBoxName);
      for (Game g in removedGames) {
        await box.put(g.getKey(), g);
      }
      talker.debug("${removedGames.length} game(s) has(ve) been restored");
    }
  }
}

void registerGamesRepostory() {
  di.registerSingleton<GamesRepository>(GamesRepositoryImpl());
}
