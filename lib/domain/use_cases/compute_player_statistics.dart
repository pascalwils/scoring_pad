import 'package:talker/talker.dart';

import '../../data/models/game.dart';
import '../../data/models/player.dart';
import '../../game_engines/game_catalog.dart';
import '../models/game_statistics.dart';
import '../repositories/games_repository.dart';

final talker = Talker();

class ComputePlayerStatistics {
  final GameCatalog _catalog;
  final GamesRepository _repository;

  ComputePlayerStatistics(this._catalog, this._repository);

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

        final engine = _catalog.getGameEngine(type);
        if (engine != null) {
          final scores = engine.getTotalScores(game);
          final playerIndex = game.getPlayers().indexWhere((it) => it.name == player.name);
          final playerScore = playerIndex < scores.length ? scores[playerIndex] : 0;
          if (engine.isWinner(game, player)) {
            stat.nbWon++;
          }
          if (stat.scoreMax == null || stat.scoreMax! < playerScore) {
            stat.scoreMax = playerScore;
          }
          if (stat.scoreMin == null || stat.scoreMin! > playerScore) {
            stat.scoreMin = playerScore;
          }
        } else {
          talker.error("Unknown game type $type in database");
        }
      }
    }
    return result;
  }
}
