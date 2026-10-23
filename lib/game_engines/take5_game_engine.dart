import 'standard_game_engine.dart';
import '../data/models/game_type.dart';
import '../common/bounds.dart';
import '../data/models/standard/standard_game_parameters.dart';

class Take5GameEngine extends StandardGameEngine {
  static const int nbMinPlayers = 2;
  static const int nbMaxPlayers = 10;
  static const parameters = StandardGameParameters(highScoreWins: false, endScoreDefined: true, endScore: 67);

  Take5GameEngine() : super(GameType.take5);

  @override
  Bounds<int> getPlayerNumberBounds() => const Bounds(min: nbMinPlayers, max: nbMaxPlayers);

  @override
  StandardGameParameters getCreationParameters() {
    return parameters;
  }

  @override
  String? getRulesFilename() {
    return "take5";
  }
}
