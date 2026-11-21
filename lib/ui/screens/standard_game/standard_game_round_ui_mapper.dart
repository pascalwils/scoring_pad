import '../../../data/models/standard/standard_game.dart';
import '../../../game_engines/game_catalog.dart';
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

  static StandardGame updateGameRound(StandardGame game, StandardGameRoundUiState uiState) {
    var copyRounds = List<List<int>>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      var playerRounds = List<int>.from(game.rounds[i], growable: true);
      playerRounds[game.currentRound] = uiState.roundData.players[i].roundScore;
      copyRounds.add(playerRounds);
    }
    return game.copyWith(rounds: copyRounds);
  }

  static StandardGame addNewRound(StandardGame game) {
    return game.copyWith();
  }
}
