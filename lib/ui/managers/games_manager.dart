import 'package:command_it/command_it.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../data/models/game.dart';
import '../../domain/repositories/games_repository.dart';

final talker = Talker();

class GamesManager {
  final GamesRepository _gamesRepository;

  final ListNotifier<Game> games = ListNotifier(data: []);

  final UndoStack<List<Game>> _undoStack = UndoStack();

  late final Command<void, List<Game>> loadAllGames;

  GamesManager(this._gamesRepository) {
    loadAllGames = Command.createAsyncNoParam<List<Game>>(() async {
      return _refreshGames();
    }, initialValue: []);
  }

  void dispose() {
    loadAllGames.dispose();
  }

  /// True if the last removal can be undone
  bool get canUndo => _undoStack.isNotEmpty;

  /// Removes the games.
  ///
  /// They disappear from [games] immediately (a swiped item must leave the list in the same frame),
  /// then they are removed from the storage. Each call can be undone with [undoRemove].
  Future<void> removeGames(List<Game> gamesToRemove) async {
    games.removeWhere(gamesToRemove.contains);
    try {
      await _gamesRepository.removeGames(gamesToRemove, _undoStack);
    } catch (e) {
      talker.error("Unable to remove games from database", e);
      // Show what is really stored
      await _refreshGames();
    }
  }

  /// Restores the games removed by the last [removeGames]
  Future<void> undoRemove() async {
    if (_undoStack.isEmpty) {
      return;
    }
    await _gamesRepository.undoRemove(_undoStack, null);
    await _refreshGames();
  }

  Future<List<Game>> _refreshGames() async {
    final result = await _gamesRepository.getAll();
    games.clear();
    games.addAll(result);
    return result;
  }
}

void registerGamesManager({required GamesRepository gamesRepository}) {
  di.registerSingleton<GamesManager>(GamesManager(gamesRepository), dispose: (m) => m.dispose());
}
