import 'dart:async';

import 'package:command_it/command_it.dart';
import 'package:scoring_pad/common/pair.dart';
import 'package:scoring_pad/data/models/favorites.dart';
import 'package:scoring_pad/data/models/game.dart';
import 'package:scoring_pad/data/models/game_state.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/domain/repositories/current_game_repository.dart';
import 'package:scoring_pad/domain/repositories/favorites_repository.dart';
import 'package:scoring_pad/domain/repositories/games_repository.dart';
import 'package:scoring_pad/domain/repositories/players_repository.dart';

class FakeGamesRepository extends GamesRepository {
  final Map<String, Game> _games = {};

  @override
  Future<List<Game>> getAll() async => List.unmodifiable(_games.values);

  @override
  Future<void> renamePlayer(Pair<Player> pairOfPlayers) async {
    List<Game> renamedGames = List.empty(growable: true);
    for (final Game game in _games.values) {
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
      _games[game.getKey()] = game;
    }
  }

  @override
  Future<void> saveGame(Game game) async => _games[game.getKey()] = game;

  @override
  Future<void> removeGames(List<Game> gamesToRemove, UndoStack<List<Game>> undoStack) async {
    List<Game> removedGames = List.empty(growable: true);
    for (Game g in gamesToRemove) {
      if (_games.remove(g.getKey()) != null) {
        removedGames.add(g);
      }
    }
    if (removedGames.isNotEmpty) {
      undoStack.push(removedGames);
    }
  }

  @override
  FutureOr<void> undoRemove(UndoStack<List<Game>> undoStack, Object? reason) async {
    if (undoStack.isNotEmpty) {
      List<Game> removedGames = undoStack.pop();
      for (final Game game in removedGames) {
        _games[game.getKey()] = game;
      }
    }
  }
}

class FakeCurrentGameRepository extends CurrentGameRepository {
  GameState? state;

  @override
  Future<GameState?> get() async => state;

  @override
  Future<void> save(GameState state) async => this.state = state;

  @override
  Future<void> clear() async => state = null;
}

class FakeFavoritesRepository extends FavoritesRepository {
  Favorites _favorites = Favorites.empty();

  @override
  Future<Favorites> getAll() async => _favorites;

  @override
  Future<void> toggle(GameType game) async {
    var entries = List.of(_favorites.entries);
    if (!entries.remove(game)) {
      entries.add(game);
    }
    _favorites = Favorites(entries: entries);
  }
}

class FakePlayersRepository extends PlayersRepository {
  final List<Player> _players = [];

  @override
  Future<void> add(Player player) async => _players.add(player);

  @override
  Future<List<Player>> getAll() async => List.unmodifiable(_players);

  @override
  Future<void> remove(Player player) async {
    _players.remove(player);
  }

  @override
  Future<void> rename(Pair<Player> pairOfPlayers) async {
    _players.remove(pairOfPlayers.first);
    _players.add(pairOfPlayers.second);
  }
}
