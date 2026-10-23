import 'package:freezed_annotation/freezed_annotation.dart';

import 'skull_king_game_mode.dart';
import 'skull_king_rules.dart';

part 'skull_king_game_parameters.freezed.dart';

@freezed
abstract class SkullKingGameParameters with _$SkullKingGameParameters {
  const factory SkullKingGameParameters({
    @Default(SkullKingGameMode.regular) SkullKingGameMode mode,
    @Default(SkullKingRules.initial) SkullKingRules rules,
    @Default(false) bool lootCardsPresent,
    @Default(false) bool advancedPirateAbilitiesEnabled,
    @Default(false) bool additionalBonusesEnabled,
    @Default(false) bool rascalScore,
    @Default(false) bool rascalCannonball,
  }) = _SkullKingGameParameters;
}
