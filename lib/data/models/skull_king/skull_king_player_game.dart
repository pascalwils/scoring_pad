import 'package:freezed_annotation/freezed_annotation.dart';

import 'skull_king_player_round.dart';

part 'skull_king_player_game.freezed.dart';

@freezed
abstract class SkullKingPlayerGame with _$SkullKingPlayerGame {
  const SkullKingPlayerGame._();

  const factory SkullKingPlayerGame({
    required List<SkullKingPlayerRound> rounds,
  }) = _SkullKingPlayerGame;

  SkullKingPlayerRound getRound(int index) => rounds[index];
}
