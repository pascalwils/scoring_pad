import '../../data/models/game_player.dart';
import '../../data/models/game_state.dart';
import '../../data/models/game_type.dart';
import '../../game_engines/game_catalog.dart';
import '../repositories/current_game_repository.dart';

class NoGameEngineFoundException implements Exception {}

class StartGameParams {
  final GameType gameType;
  final List<GamePlayer> players;

  StartGameParams(this.gameType, this.players);
}

class StartGame {
  final GameCatalog _catalog;
  final CurrentGameRepository _repository;

  StartGame(this._catalog, this._repository);

  Future<GameState> execute(StartGameParams params) async {
    final game = _catalog.getGameEngine(params.gameType)?.createGame(params.players);
    if (game != null) {
      final state = GameState(gameType: params.gameType, players: params.players, game: game);
      await _repository.save(state);
      return state;
    } else {
      throw NoGameEngineFoundException();
    }
  }
}
