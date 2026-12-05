import '../../common/logger.dart';
import '../../data/models/game.dart';
import '../../data/models/player.dart';
import '../../game_engines/game_catalog.dart';
import '../models/game_statistics.dart';
import '../repositories/games_repository.dart';

class ComputePlayerStatistics {
  final GamesRepository _repository;

  ComputePlayerStatistics(this._repository);

  Future<List<GameStatistics>> execute(Player player) async {
    List<Game> games = await _repository.getAll();
    List<GameStatistics> result = List.empty(growable: true);
    for (Game game in games) {
      if (game.isFinished() && game.getPlayers().contains(player)) {
        final type = game.getGameType();
        final statIndex = result.indexWhere((it) => it.type == type);
        final stat = statIndex >= 0 ? result[statIndex] : GameStatistics(type);
        if (statIndex == -1) {
          result.add(stat);
        }

        stat.nbPlayed++;

        final engine = GameCatalog().getGameEngine(type);
        final scores = engine?.totalScoresOf(game);
        if (engine != null && scores != null) {
          final playerIndex = game.getPlayers().indexWhere((it) => it.name == player.name);
          final playerScore = playerIndex < scores.length ? scores[playerIndex] : 0;
          if (engine.isWinnerOf(game, player)) {
            stat.nbWon++;
          }
          if (stat.scoreMax == null || stat.scoreMax! < playerScore) {
            stat.scoreMax = playerScore;
          }
          if (stat.scoreMin == null || stat.scoreMin! > playerScore) {
            stat.scoreMin = playerScore;
          }
        } else {
          talker.error("No engine able to score a game of type $type found in database");
        }
      }
    }
    return result;
  }
}
