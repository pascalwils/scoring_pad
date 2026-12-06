import 'dart:math';

import '../data/models/standard/standard_game.dart';
import '../data/models/standard/standard_game_parameters.dart';
import 'game_engine.dart';
import 'game_params.dart';
import '../data/models/player.dart';
import '../data/models/game_type.dart';

abstract class StandardGameEngine extends GameEngine<StandardGame> {
  final GameType type;

  StandardGameEngine(this.type);

  @override
  StandardGame createGame(GameParams params) {
    final players = params.players;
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
  List<int> getTotalScores(StandardGame game) {
    return game.rounds.map((it) => it.fold(0, (a, b) => a + b)).toList(growable: false);
  }

  /// A player wins when nobody has a better score: the players that are tied are all winners
  @override
  bool isWinner(StandardGame game, Player player) {
    if (!game.isFinished()) {
      return false;
    }
    final playerIndex = game.players.indexWhere((it) => it.name == player.name);
    if (playerIndex < 0) {
      return false;
    }
    final scores = getTotalScores(game);
    final bestScore = game.parameters.highScoreWins ? scores.reduce(max) : scores.reduce(min);
    return scores[playerIndex] == bestScore;
  }

  StandardGameParameters getCreationParameters();
}
