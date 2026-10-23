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
      rounds: List.filled(players.length, List.filled(1, 0)),
    );
  }

  @override
  void continueGame() {
    // final currentGame = ref.read(currentGameManager).game as StandardGame;
    // if (currentGame.isFinished()) {
    //   endGame(context, ref);
    // } else {
    //   context.go('/${StandardGameRoundScreen.path}');
    // }
  }

  @override
  void endGame() {
    // final game = ref.read(currentGameManager).game as StandardGame;
    // ref.read(gamesManager.notifier).saveGame(game.copyWith(finished: true));
    // context.go('/${StandardGameEndScreen.path}');
  }

  @override
  List<int> getTotalScores(Game game) {
    final standardGame = game as StandardGame;
    return standardGame.rounds.map((it) => it.fold(0, (a, b) => a + b)).toList(growable: false);
  }

  @override
  bool isWinner(Game game, Player player) {
    final standardGame = game as StandardGame;
    if (standardGame.isFinished()) {
      final scores = getTotalScores(game);
      final playerIndex = standardGame.players.indexWhere((it) => it.name == player.name);
      final playerScore = scores[playerIndex];
      if (standardGame.parameters.highScoreWins) {
        final maxScore = scores.reduce(max);
        if (scores.indexOf(maxScore) == playerIndex || playerScore >= maxScore) {
          return true;
        }
      } else {
        final minScore = scores.reduce(min);
        if (scores.indexOf(minScore) == playerIndex || playerScore <= minScore) {
          return true;
        }
      }
    }
    return false;
  }

  StandardGameParameters getCreationParameters();
}
