import 'package:freezed_annotation/freezed_annotation.dart';

import 'skull_king_game_mode.dart';
import 'skull_king_rules.dart';

part 'skull_king_game_parameters.freezed.dart';

@freezed
abstract class SkullKingGameParameters with _$SkullKingGameParameters {
  /// Number of cards of the biggest round of the game modes
  static const nbMaxCards = 10;

  const factory SkullKingGameParameters({
    @Default(SkullKingGameMode.regular) SkullKingGameMode mode,
    @Default(SkullKingRules.initial) SkullKingRules rules,
    @Default(false) bool lootCardsPresent,
    @Default(false) bool advancedPirateAbilitiesEnabled,
    @Default(false) bool freeAdjustmentEnabled,
    @Default(false) bool rascalScore,
    @Default(false) bool rascalCannonball,
    @Default(false) bool expansionPack2025,

    /// Number of cards that can be dealt to a player at most: the rounds of more cards are played with this number
    @Default(SkullKingGameParameters.nbMaxCards) int maxNbCards,
  }) = _SkullKingGameParameters;
}
