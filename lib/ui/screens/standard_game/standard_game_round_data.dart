import 'package:freezed_annotation/freezed_annotation.dart';

import 'standard_game_player_round_state.dart';

part 'standard_game_round_data.freezed.dart';

@freezed
abstract class StandardGameRoundData with _$StandardGameRoundData {
  const factory StandardGameRoundData({
    required List<StandardGamePlayerRoundState> players,
    required int total,
    int? remainder,
  }) = _StandardGameRoundData;
}
