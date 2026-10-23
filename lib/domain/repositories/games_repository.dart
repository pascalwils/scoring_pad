import 'dart:async';

import 'package:command_it/command_it.dart';

import '../../common/pair.dart';
import '../../data/models/game.dart';
import '../../data/models/player.dart';

abstract class GamesRepository {
  Future<List<Game>> getAll();
  Future<void> saveGame(Game game);
  Future<void> renamePlayer(Pair<Player> pairOfPlayers);
  Future<void> removeGames(List<Game> gamesToRemove, UndoStack<List<Game>> undoStack);
  FutureOr<void> undoRemove(UndoStack<List<Game>> undoStack, Object? reason);
}
