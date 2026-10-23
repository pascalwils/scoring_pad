import 'package:freezed_annotation/freezed_annotation.dart';

import 'player.dart';

part 'game_player.freezed.dart';

@freezed
abstract class GamePlayer with _$GamePlayer {
  const GamePlayer._();

  const factory GamePlayer({required String name, required int colorIndex}) = _GamePlayer;

  factory GamePlayer.fromPlayer(Player player, int colorIndex) {
    return GamePlayer(name: player.name, colorIndex: colorIndex);
  }
}
