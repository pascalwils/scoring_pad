import 'dart:async';

import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

import '../../../data/models/game.dart';
import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_round_field.dart';
import '../../managers/current_game_manager.dart';
import 'skull_king_round_data.dart';
import 'skull_king_round_ui_state.dart';
import 'skull_king_ui_mapper.dart';

final talker = Talker();

/// The current game (held by [CurrentGameManager]) is the single source of truth:
/// every change is written into the game and persisted, and [uiState] is derived from it.
class SkullKingRoundViewModel {
  final CurrentGameManager _currentGameManager;

  final uiState = ValueNotifier<SkullKingRoundUiState?>(null);

  late final Command<void, void> nextRound;
  late final Command<void, Game?> endGame;

  SkullKingGame? _game;

  SkullKingRoundViewModel(this._currentGameManager) {
    _currentGameManager.currentGame.addListener(_onCurrentGameChanged);
    _onCurrentGameChanged();

    nextRound = Command.createAsyncNoParamNoResult(() async {
      final game = _game;
      if (game == null) {
        throw NoCurrentGameException();
      }
      if (SkullKingUiMapper.isLastRound(game)) {
        // There is no round after the last one: the game must be ended
        return;
      }
      await _currentGameManager.saveCurrentGame(SkullKingUiMapper.addNewRound(game));
    });

    endGame = Command.createAsyncNoParam<Game?>(() async {
      talker.debug("Ending current Skull King game");
      final game = _game;
      if (game == null) {
        throw NoCurrentGameException();
      }
      final finished = SkullKingUiMapper.finishGame(game);
      if (finished != null) {
        await _currentGameManager.finishGame(finished);
        return finished;
      }
      await _currentGameManager.endGame.runAsync(false);
      _game = null;
      uiState.value = null;
      return null;
    }, initialValue: null);
  }

  void dispose() {
    _currentGameManager.currentGame.removeListener(_onCurrentGameChanged);
    nextRound.dispose();
    endGame.dispose();
    uiState.dispose();
  }

  void updateField(int playerIndex, SkullKingRoundField field, int newValue) {
    _update((data) => SkullKingUiMapper.updateScore(data, playerIndex, field, newValue));
  }

  void updateCannonBall(int playerIndex, bool cannonball) {
    _update((data) => SkullKingUiMapper.updateCannonBall(data, playerIndex, cannonball));
  }

  void _update(SkullKingRoundData Function(SkullKingRoundData) change) {
    final game = _game;
    final state = uiState.value;
    if (game == null || state == null) {
      throw NoCurrentGameException();
    }

    final updatedGame = SkullKingUiMapper.updateGameRound(game: game, data: change(state.roundData));
    // The manager updates the current game synchronously, so the UI state follows immediately
    unawaited(
      _currentGameManager.saveCurrentGame(updatedGame).catchError((Object e) {
        talker.error("Unable to save the current game", e);
      }),
    );
  }

  void _onCurrentGameChanged() {
    final game = _currentGameManager.currentGame.value?.game;
    // A finished game has no current round anymore
    if (game is SkullKingGame && !game.isFinished()) {
      _game = game;
      uiState.value = SkullKingUiMapper.fromGame(game);
    }
  }
}
