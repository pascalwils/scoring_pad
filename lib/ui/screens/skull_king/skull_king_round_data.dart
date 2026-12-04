import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';

import 'skull_king_player_round_state.dart';

part 'skull_king_round_data.freezed.dart';

@freezed
abstract class SkullKingRoundData with _$SkullKingRoundData {
  const factory SkullKingRoundData({
    required int nbCards,
    required int nbWon,
    required int nbRounds,
    required List<SkullKingPlayerRoundState> players,
    required SkullKingGameParameters parameters,
  }) = _SkullKingRoundData;
}
