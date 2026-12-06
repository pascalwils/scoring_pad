import '../../../data/models/standard/standard_game.dart';
import '../../../game_engines/game_catalog.dart';
import 'standard_game_round_data.dart';
import 'standard_game_round_ui_state.dart';
import 'standard_game_ui_tools.dart';

class StandardGameUiMapper {
  static StandardGameRoundUiState fromGame(StandardGame game) {
    final roundData = StandardGameUiTools.computeRoundData(game, game.currentRound);
    final gameType = game.getGameType();
    final rulesFilename = GameCatalog().getGameEngine(gameType)?.getRulesFilename();

    return StandardGameRoundUiState(
      gameType: gameType,
      rulesFilename: rulesFilename,
      currentRound: game.currentRound,
      roundData: roundData,
      isGameEnd: StandardGameUiTools.computeGameEnd(game.parameters, roundData.players),
      canEndCurrentRound: StandardGameUiTools.computeCanEndCurrentRound(game.parameters, roundData.total),
      scoreState: StandardGameUiTools.computeScoresFromGame(game),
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
}
