import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import '../common/constants.dart';
import 'standard_game_engine.dart';
import '../common/bounds.dart';
import '../settings/pref_keys.dart';
import '../data/models/game_type.dart';
import '../data/models/standard/standard_game_parameters.dart';

class FreeGameEngine extends StandardGameEngine {
  FreeGameEngine() : super(GameType.free);

  @override
  Bounds<int> getPlayerNumberBounds() => const Bounds(min: 2, max: nbMaxPlayers);

  @override
  StandardGameParameters getCreationParameters() {
    final pref = di.get<PrefServiceShared>();
    return StandardGameParameters(
      highScoreWins: pref.get(fgHighScoreWin),
      roundScoreDefined: pref.get(fgRoundScoreDefined),
      roundScore: pref.get(fgRoundScore),
      authorizedNegativeScore: pref.get(fgAllowNegativeScore),
      endScoreDefined: pref.get(fgEndScoreDefined),
      endScore: pref.get(fgEndScore),
    );
  }
}
