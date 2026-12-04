import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/skull_king/skull_king_player_round.dart';

part 'skull_king_player_round_state.freezed.dart';

@freezed
abstract class SkullKingPlayerRoundState with _$SkullKingPlayerRoundState {
  const factory SkullKingPlayerRoundState({
    required String name,
    required int colorIndex,
    required int totalScore,
    required int roundScore,
    required int nbCards,
    required SkullKingPlayerRound round,
    SkullKingPlayerRound? initialRound,
  }) = _SkullKingPlayerRoundState;
}
