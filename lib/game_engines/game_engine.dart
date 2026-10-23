import '../data/models/game.dart';
import '../data/models/game_player.dart';
import '../common/bounds.dart';
import '../data/models/player.dart';

abstract class GameEngine {
  Game createGame(List<GamePlayer> players);

  void continueGame();

  Bounds<int> getPlayerNumberBounds();

  void endGame();

  List<int> getTotalScores(Game game);

  bool isWinner(Game game, Player player);

  String? getRulesFilename() => null;
}
