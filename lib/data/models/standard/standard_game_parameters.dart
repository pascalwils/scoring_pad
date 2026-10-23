import 'package:freezed_annotation/freezed_annotation.dart';

part 'standard_game_parameters.freezed.dart';

@freezed
abstract class StandardGameParameters with _$StandardGameParameters {
  const factory StandardGameParameters({
    @Default(true) bool highScoreWins,
    @Default(false) bool roundScoreDefined,
    @Default(0) int roundScore,
    @Default(false) bool authorizedNegativeScore,
    @Default(false) bool endScoreDefined,
    @Default(0) int endScore,
  }) = _StandardGameParameters;
}
