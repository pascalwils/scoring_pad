import 'dart:math';

import '../data/models/standard/standard_game.dart';
import '../data/models/standard/standard_game_parameters.dart';
import 'game_engine.dart';
import '../data/models/game.dart';
import '../data/models/player.dart';
import '../data/models/game_player.dart';
import '../data/models/game_type.dart';

abstract class StandardGameEngine extends GameEngine {
  final GameType type;

  StandardGameEngine(this.type);

  @override
  Game createGame(List<GamePlayer> players) {
    return StandardGame(
      type: type,
      players: players,
      currentRound: 0,
      finished: false,
      startTime: DateTime.now(),
      parameters: getCreationParameters(),
      // One independent list per player: they must never share the same instance
      rounds: List.generate(players.length, (_) => [0]),
    );
  }

  @override
  List<int> getTotalScores(Game game) {
    final standardGame = game as StandardGame;
    return standardGame.rounds.map((it) => it.fold(0, (a, b) => a + b)).toList(growable: false);
  }

  /// A player wins when nobody has a better score: the players that are tied are all winners
  @override
  bool isWinner(Game game, Player player) {
    final standardGame = game as StandardGame;
    if (!standardGame.isFinished()) {
      return false;
    }
    final playerIndex = standardGame.players.indexWhere((it) => it.name == player.name);
    if (playerIndex < 0) {
      return false;
    }
    final scores = getTotalScores(game);
    final bestScore = standardGame.parameters.highScoreWins ? scores.reduce(max) : scores.reduce(min);
    return scores[playerIndex] == bestScore;
  }

  StandardGameParameters getCreationParameters();
}
