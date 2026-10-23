import 'standard_game_engine.dart';
import '../data/models/game_type.dart';
import '../common/bounds.dart';
import '../data/models/standard/standard_game_parameters.dart';

class PapayooGameEngine extends StandardGameEngine {
  static const int nbMinPlayers = 3;
  static const int nbMaxPlayers = 8;
  static const parameters = StandardGameParameters(
    highScoreWins: false,
    roundScoreDefined: true,
    roundScore: 250,
    authorizedNegativeScore: false,
  );

  PapayooGameEngine() : super(GameType.papayoo);

  @override
  Bounds<int> getPlayerNumberBounds() => const Bounds(min: nbMinPlayers, max: nbMaxPlayers);

  @override
  StandardGameParameters getCreationParameters() {
    return parameters;
  }

  @override
  String? getRulesFilename() {
    return "papayoo";
  }
}
