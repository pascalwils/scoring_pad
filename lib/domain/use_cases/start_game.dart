import '../../data/models/game_player.dart';
import '../../data/models/game_state.dart';
import '../../data/models/game_type.dart';
import '../../game_engines/game_catalog.dart';
import '../../game_engines/game_params.dart';
import '../repositories/current_game_repository.dart';

class NoGameEngineFoundException implements Exception {}

class StartGameParams {
  final GameType gameType;
  final GameParams gameParams;

  StartGameParams(this.gameType, this.gameParams);

  List<GamePlayer> get players => gameParams.players;
}

class StartGame {
  final CurrentGameRepository _repository;

  StartGame(this._repository);

  Future<GameState> execute(StartGameParams params) async {
    final game = GameCatalog().getGameEngine(params.gameType)?.createGame(params.gameParams);
    if (game != null) {
      final state = GameState(gameType: params.gameType, players: params.players, game: game);
      await _repository.save(state);
      return state;
    } else {
      throw NoGameEngineFoundException();
    }
  }
}
