import '../../data/models/game.dart';
import '../../data/models/game_player.dart';
import '../../data/models/game_state.dart';
import '../repositories/current_game_repository.dart';

class ResumeGame {
  final CurrentGameRepository repository;

  ResumeGame(this.repository);

  Future<GameState?> execute(Game game) async {
    int colorIndex = 0;
    final players = game.getPlayers().map((it) => GamePlayer(name: it.name, colorIndex: colorIndex++)).toList();
    final state = GameState(gameType: game.getGameType(), players: players, game: game);
    await repository.save(state);
    return state;
  }
}
