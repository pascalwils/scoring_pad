import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/game_type.dart';
import '../../widgets/score_widget_state.dart';
import 'standard_game_round_data.dart';

part 'standard_game_round_ui_state.freezed.dart';

@freezed
abstract class StandardGameRoundUiState with _$StandardGameRoundUiState {
  const StandardGameRoundUiState._();

  const factory StandardGameRoundUiState({
    required StandardGameRoundData roundData,
    required GameType gameType,
    required String? rulesFilename,
    required int currentRound,
    required bool isGameEnd,
    required bool canEndCurrentRound,
    required ScoreWidgetState scoreState,
  }) = _StandardGameRoundUiState;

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
