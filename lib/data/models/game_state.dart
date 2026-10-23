import 'package:freezed_annotation/freezed_annotation.dart';

import 'game.dart';
import 'game_player.dart';
import 'game_type.dart';

part 'game_state.freezed.dart';

@freezed
abstract class GameState with _$GameState {
  const GameState._();

  factory GameState.empty() {
    return const GameState(players: []);
  }

  const factory GameState({GameType? gameType, required List<GamePlayer> players, Game? game}) = _GameState;

  bool isInProgress() => players.isNotEmpty && game != null && !game!.isFinished();
}
