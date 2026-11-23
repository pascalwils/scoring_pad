import '../../data/models/game.dart';
import '../../data/models/game_player.dart';
import '../../data/models/game_state.dart';
import '../repositories/current_game_repository.dart';

class ResumeGame {
  final CurrentGameRepository repository;

  ResumeGame(this.repository);

  /// Builds the state of the given game, without saving it
  GameState buildState(Game game) {
    int colorIndex = 0;
    final players = game.getPlayers().map((it) => GamePlayer(name: it.name, colorIndex: colorIndex++)).toList();
    return GameState(gameType: game.getGameType(), players: players, game: game);
  }

  /// Makes the given game the current game
  Future<GameState?> execute(Game game) async {
    final state = buildState(game);
    await repository.save(state);
    return state;
  }
}
