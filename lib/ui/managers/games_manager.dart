import 'package:command_it/command_it.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../data/models/game.dart';
import '../../domain/repositories/games_repository.dart';

final talker = Talker();

class GamesManager {
  final GamesRepository _gamesRepository;

  final ListNotifier<Game> games = ListNotifier(data: []);

  late final Command<void, List<Game>> loadAllGames;
  late final Command<List<Game>, void> removeGames;

  GamesManager(this._gamesRepository) {
    loadAllGames = Command.createAsyncNoParam<List<Game>>(() async {
      return _refreshGames();
    }, initialValue: []);

    removeGames =
        Command.createUndoableNoResult<List<Game>, List<Game>>(
            (gamesToRemove, undoStack) => _gamesRepository.removeGames(gamesToRemove, undoStack),
            undo: (undoStack, reason) => _gamesRepository.undoRemove(undoStack, reason),
            restriction: loadAllGames.isRunningSync,
          )
          ..errors.listen((error, _) {
            if (error != null) {
              talker.error("Unable to remove games from database: ${error.error}");
            }
          });
  }

  void dispose() {
    loadAllGames.dispose();
    removeGames.dispose();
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
