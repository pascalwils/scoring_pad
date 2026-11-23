import 'dart:async';

import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

import '../../../data/models/game.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../managers/current_game_manager.dart';
import 'standard_game_round_ui_state.dart';
import 'standard_game_round_ui_mapper.dart';
import 'standard_game_ui_tools.dart';

final talker = Talker();

class NoCurrentGameException implements Exception {}

/// The current game (held by [CurrentGameManager]) is the single source of truth:
/// every change is written into the game and persisted, and [uiState] is derived from it.
class StandardGameRoundViewModel {
  final CurrentGameManager _currentGameManager;

  final uiState = ValueNotifier<StandardGameRoundUiState?>(null);

  late final Command<void, void> nextRound;
  late final Command<void, Game?> endGame;

  StandardGame? _game;

  StandardGameRoundViewModel(this._currentGameManager) {
    _currentGameManager.currentGame.addListener(_onCurrentGameChanged);
    _onCurrentGameChanged();

    nextRound = Command.createAsyncNoParamNoResult(() async {
      final game = _game;
      if (game == null) {
        throw NoCurrentGameException();
      }
      await _currentGameManager.saveCurrentGame(StandardGameUiMapper.addNewRound(game));
    });

    endGame = Command.createAsyncNoParam<Game?>(() async {
      talker.debug("Ending current standard game");
      final game = _game;
      final state = uiState.value;
      if (game == null || state == null) {
        throw NoCurrentGameException();
      }
      final finished = StandardGameUiMapper.finishGame(game, canEndCurrentRound: state.canEndCurrentRound);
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

  void _onCurrentGameChanged() {
    final game = _currentGameManager.currentGame.value?.game;
    // A finished game has no current round anymore
    if (game is StandardGame && !game.isFinished()) {
      _game = game;
      uiState.value = StandardGameUiMapper.fromGame(game);
    }
  }

  void updateRoundScore(int playerIndex, int newScore) {
    final game = _game;
    final state = uiState.value;
    if (game == null || state == null) {
      throw NoCurrentGameException();
    }

    final newRoundData = StandardGameUiTools.updateScore(game.parameters, state.roundData, playerIndex, newScore);
    final updatedGame = StandardGameUiMapper.updateGameRound(game, newRoundData);
    // The manager updates the current game synchronously, so the UI state follows immediately
    unawaited(
      _currentGameManager.saveCurrentGame(updatedGame).catchError((Object e) {
        talker.error("Unable to save the current game", e);
      }),
    );
  }
}
