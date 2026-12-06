import 'dart:math';

import '../../../data/models/standard/standard_game.dart';
import '../../../data/models/standard/standard_game_parameters.dart';
import '../../../game_engines/game_catalog.dart';
import '../../widgets/score_widget_state.dart';
import 'standard_game_player_round_state.dart';
import 'standard_game_round_data.dart';
import 'standard_game_round_ui_state.dart';

class StandardGameUiMapper {
  static StandardGameRoundUiState fromGame(StandardGame game) {
    final roundData = computeRoundData(game, game.currentRound);
    final gameType = game.getGameType();
    final rulesFilename = GameCatalog().getGameEngine(gameType)?.getRulesFilename();

    return StandardGameRoundUiState(
      gameType: gameType,
      rulesFilename: rulesFilename,
      currentRound: game.currentRound,
      roundData: roundData,
      isGameEnd: computeGameEnd(game.parameters, roundData.players),
      canEndCurrentRound: computeCanEndCurrentRound(game.parameters, roundData.total),
      scoreState: computeScoresFromGame(game),
    );
  }

  /// Writes the scores of [roundData] into the game, for [roundIndex] (the current round by default).
  static StandardGame updateGameRound(StandardGame game, StandardGameRoundData roundData, {int? roundIndex}) {
    final index = roundIndex ?? game.currentRound;
    final copyRounds = <List<int>>[];
    for (int i = 0; i < game.players.length; i++) {
      final playerRounds = List<int>.from(game.rounds[i]);
      playerRounds[index] = roundData.players[i].roundScore;
      copyRounds.add(playerRounds);
    }
    return game.copyWith(rounds: copyRounds);
  }

  /// Starts a new round: every player gets a new score slot set to 0.
  static StandardGame addNewRound(StandardGame game) {
    return game.copyWith(
      currentRound: game.currentRound + 1,
      rounds: [
        for (final playerRounds in game.rounds) [...playerRounds, 0],
      ],
    );
  }

  /// Returns true if nobody scored anything in the current round.
  static bool isCurrentRoundEmpty(StandardGame game) {
    return game.rounds.every((playerRounds) => playerRounds[game.currentRound] == 0);
  }

  /// Computes the finished version of [game].
  ///
  /// Once finished, [StandardGame.currentRound] is the number of played rounds.
  /// Returns null if the game is not worth saving (nothing played yet).
  static StandardGame? finishGame(StandardGame game, {required bool canEndCurrentRound}) {
    final currentRoundEmpty = isCurrentRoundEmpty(game);
    if (game.currentRound == 0 && (currentRoundEmpty || !canEndCurrentRound)) {
      return null;
    }
    if (currentRoundEmpty) {
      // Drop the round that has just been started but never played
      return game.copyWith(
        finished: true,
        rounds: [for (final playerRounds in game.rounds) playerRounds.sublist(0, playerRounds.length - 1)],
      );
    }
    return game.copyWith(finished: true, currentRound: game.currentRound + 1);
  }

  static StandardGameRoundData computeRoundData(StandardGame game, int round) {
    final total = game.rounds.map((playerRounds) => playerRounds[round]).fold(0, (a, b) => a + b);
    final remainder = game.parameters.roundScoreDefined ? game.parameters.roundScore - total : null;
    final players = _computePlayersFromGame(game, round);
    return StandardGameRoundData(players: players, total: total, remainder: remainder);
  }

  static List<StandardGamePlayerRoundState> _computePlayersFromGame(StandardGame game, int round) {
    final players = List<StandardGamePlayerRoundState>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      final rounds = game.rounds[i];
      players.add(
        StandardGamePlayerRoundState(
          name: game.players[i].name,
          colorIndex: game.players[i].colorIndex,
          totalScore: rounds.take(round).fold(0, (a, b) => a + b),
          roundScore: rounds[round],
        ),
      );
    }
    return players;
  }

  static bool computeGameEnd(StandardGameParameters parameters, List<StandardGamePlayerRoundState> players) {
    if (parameters.endScoreDefined && players.isNotEmpty) {
      final maxScore = players.map((it) => it.totalScore + it.roundScore).reduce(max);
      return maxScore >= parameters.endScore;
    }
    return false;
  }

  static ScoreWidgetState computeScoresFromGame(StandardGame game) {
    final currentRound = game.currentRound;
    final playerScores = List<PlayerScore>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      final scores = List<int>.empty(growable: true);
      final playerRounds = game.rounds[i];
      int total = 0;
      scores.add(0);
      for (int j = 0; j < currentRound; j++) {
        total += playerRounds[j];
        scores.add(total);
      }
      playerScores.add(PlayerScore(player: game.players[i], scores: scores));
    }
    if (game.parameters.highScoreWins) {
      playerScores.sort((s1, s2) => s2.scores.last.compareTo(s1.scores.last));
    } else {
      playerScores.sort((s1, s2) => s1.scores.last.compareTo(s2.scores.last));
    }
    return ScoreWidgetState(scores: playerScores);
  }

  static bool computeCanEndCurrentRound(StandardGameParameters parameters, int roundTotal) {
    return !parameters.roundScoreDefined || (roundTotal == parameters.roundScore);
  }

  static StandardGameRoundData updateScore(
    StandardGameParameters parameters,
    StandardGameRoundData roundData,
    int playerIndex,
    int newScore,
  ) {
    final players = List<StandardGamePlayerRoundState>.from(roundData.players);
    final clampedScore = parameters.authorizedNegativeScore ? newScore : max(0, newScore);
    players[playerIndex] = players[playerIndex].copyWith(roundScore: clampedScore);
    final roundTotal = players.map((it) => it.roundScore).fold(0, (a, b) => a + b);
    final remainder = parameters.roundScoreDefined ? parameters.roundScore - roundTotal : null;
    return StandardGameRoundData(players: players, total: roundTotal, remainder: remainder);
  }
}
