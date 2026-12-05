import '../data/models/game.dart';
import '../data/models/game_player.dart';
import '../common/bounds.dart';
import '../data/models/player.dart';

/// Rules of a kind of game, for the games of type [G].
///
/// The engines of the [GameCatalog] are seen as `GameEngine<Game>`: the callers that only know a [Game]
/// must use [totalScoresOf] and [isWinnerOf], which check the type of the game, instead of
/// [getTotalScores] and [isWinner].
abstract class GameEngine<G extends Game> {
  G createGame(List<GamePlayer> players);

  Bounds<int> getPlayerNumberBounds();

  List<int> getTotalScores(G game);

  bool isWinner(G game, Player player);

  /// Total scores of [game], or null if it is not a game of this engine
  List<int>? totalScoresOf(Game game) => game is G ? getTotalScores(game) : null;

  /// True if [player] is a winner of [game], false if not or if it is not a game of this engine
  bool isWinnerOf(Game game, Player player) => game is G && isWinner(game, player);

  String? getRulesFilename() => null;
}
