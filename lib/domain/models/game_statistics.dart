import '../../data/models/game_type.dart';

class GameStatistics {
  final GameType type;
  int nbPlayed = 0;
  int nbWon = 0;
  int? scoreMax;
  int? scoreMin;

  GameStatistics(this.type);
}
