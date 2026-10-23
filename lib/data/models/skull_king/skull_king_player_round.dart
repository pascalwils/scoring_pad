import 'package:freezed_annotation/freezed_annotation.dart';

import 'skull_king_round_field.dart';

part 'skull_king_player_round.freezed.dart';

@freezed
abstract class SkullKingPlayerRound with _$SkullKingPlayerRound {
  const SkullKingPlayerRound._();

  const factory SkullKingPlayerRound({
    @Default({}) Map<SkullKingRoundField, int> fields,
    @Default(null) bool? cannonball,
  }) = _SkullKingPlayerRound;

  int getValue(SkullKingRoundField field) => fields[field] ?? 0;
}
