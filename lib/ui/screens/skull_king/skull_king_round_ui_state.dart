import 'package:freezed_annotation/freezed_annotation.dart';

import '../../widgets/score_widget_state.dart';
import 'skull_king_round_data.dart';

part 'skull_king_round_ui_state.freezed.dart';

@freezed
abstract class SkullKingRoundUiState with _$SkullKingRoundUiState {
  const SkullKingRoundUiState._();
  const factory SkullKingRoundUiState({
    required SkullKingRoundData roundData,
    required int currentRound,
    required int nbRounds,
    required bool isGameEnd,
    required ScoreWidgetState scoreState,
  }) = _SkullKingRoundUiState;
}
