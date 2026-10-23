import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/game_type.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../../game_engines/game_catalog.dart';
import '../../widgets/score_widget_state.dart';
import 'standard_game_round_data.dart';
import 'standard_game_ui_tools.dart';

part 'standard_game_round_view_model.freezed.dart';

@freezed
abstract class StandardGameRoundViewModel with _$StandardGameRoundViewModel {
  const StandardGameRoundViewModel._();

  const factory StandardGameRoundViewModel({
    required StandardGameRoundData roundData,
    required GameType gameType,
    required String? rulesFilename,
    required int currentRound,
    required bool isGameEnd,
    required bool canEndCurrentRound,
    required ScoreWidgetState scoreState,
  }) = _StandardGameRoundViewModel;

  factory StandardGameRoundViewModel.fromGame(StandardGame game) {
    final roundData = StandardGameUiTools.computeRoundData(game, game.currentRound);
    final gameType = game.getGameType();
    final rulesFilename = di<GameCatalog>().getGameEngine(gameType)?.getRulesFilename();

    return StandardGameRoundViewModel(
      gameType: gameType,
      rulesFilename: rulesFilename,
      currentRound: game.currentRound,
      roundData: roundData,
      isGameEnd: StandardGameUiTools.computeGameEnd(game.parameters, roundData.players),
      canEndCurrentRound: StandardGameUiTools.computeCanEndCurrentRound(game.parameters, roundData.total),
      scoreState: StandardGameUiTools.computeScoresFromGame(game),
    );
  }

  bool isEmpty() {
    // Check if last round is all 0
    for (int i = 0; i < roundData.players.length; i++) {
      if (roundData.players[i].roundScore != 0) {
        return false;
      }
    }
    return true;
  }
}
