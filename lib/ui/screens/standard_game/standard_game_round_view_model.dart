import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

import '../../../data/models/game.dart';
import '../../../data/models/game_state.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../../data/models/standard/standard_game_parameters.dart';
import '../../managers/current_game_manager.dart';
import 'standard_game_round_ui_state.dart';
import 'standard_game_round_ui_mapper.dart';
import 'standard_game_ui_tools.dart';

final talker = Talker();

class NoCurrentGameException implements Exception {}

class StandardGameRoundViewModel {
  final CurrentGameManager _currentGameManager;

  final uiState = ValueNotifier<StandardGameRoundUiState?>(null);

  late final Command<void, void> nextRound;
  late final Command<void, Game?> endGame;

  StandardGameParameters? _parameters;
  GameState? _currentGame;

  StandardGameRoundViewModel(this._currentGameManager) {
    _currentGameManager.currentGame.map((game) {
      _currentGame = game;
      assert(_currentGame != null && _currentGame!.game != null);
      _updateFromGame(_currentGame!.game as StandardGame);
    });

    nextRound = Command.createAsyncNoParamNoResult(() async {
      if (uiState.value != null) {
        final uiStateValue = uiState.value!;

        final newRoundIndex = uiStateValue.currentRound + 1;
        final roundTotal = 0;

        final currentGame = _currentGame!.game as StandardGame;
        final updatedGame = currentGame.copyWith(currentRound: newRoundIndex);
        await _currentGameManager.updateGame.runAsync(updatedGame);
        uiState.value = StandardGameUiMapper.fromGame(updatedGame);
      }
    });

    endGame = Command.createAsyncNoParam<Game?>(() async {
      talker.debug("Ending current standard game");
      if (uiState.value != null) {
        final uiStateValue = uiState.value!;
        if (uiStateValue.currentRound > 0 || (!uiStateValue.isEmpty() && uiStateValue.canEndCurrentRound)) {
          final finished = StandardGameUiMapper.updateGameRound(_currentGame!.game as StandardGame, uiStateValue);
          await _currentGameManager.endGame.runAsync(true);
          _currentGame = null;
          uiState.value = null;
          return finished;
        } else {
          await _currentGameManager.endGame.runAsync(false);
          _currentGame = null;
          uiState.value = null;
          return null;
        }
      } else {
        throw NoCurrentGameException();
      }
    }, initialValue: null);
  }

  void dispose() {
    nextRound.dispose();
    endGame.dispose();
  }

  void _updateFromGame(StandardGame game) {
    _parameters = game.parameters;
    uiState.value = StandardGameUiMapper.fromGame(game);
  }

  void updateRoundScore(int playerIndex, int newScore) {
    if (uiState.value == null) {
      throw NoCurrentGameException();
    }

    final newRoundData = StandardGameUiTools.updateScore(_parameters!, uiState.value!.roundData, playerIndex, newScore);
    uiState.value = uiState.value!.copyWith(
      roundData: newRoundData,
      isGameEnd: StandardGameUiTools.computeGameEnd(_parameters!, newRoundData.players),
      canEndCurrentRound: StandardGameUiTools.computeCanEndCurrentRound(_parameters!, newRoundData.total),
    );
  }

  // StandardGame _updateGameFromState({required StandardGame game, int? roundIndex, bool endGame = false}) {
  //   bool updateRound = true;
  //   if (endGame) {
  //     updateRound = !_isEmpty();
  //   }
  //   if (updateRound) {
  //     var copyRounds = List<List<int>>.empty(growable: true);
  //     for (int i = 0; i < game.players.length; i++) {
  //       var playerRounds = List<int>.from(game.rounds[i], growable: true);
  //       playerRounds[roundIndex ?? game.currentRound] = players[i].roundScore;
  //       if (roundIndex == null && !endGame) {
  //         playerRounds.add(0);
  //       }
  //       copyRounds.add(playerRounds);
  //     }
  //     if ((roundIndex == null && !endGame) || endGame) {
  //       return game.copyWith(currentRound: game.currentRound + 1, rounds: copyRounds);
  //     }
  //     return game.copyWith(rounds: copyRounds);
  //   } else {
  //     // clean last round if empty
  //     if (game.rounds.every((it) => it.last == 0)) {
  //       final newRounds = game.rounds
  //           .map((it) => it.take(it.length - 1).toList(growable: false))
  //           .toList(growable: false);
  //       return game.copyWith(rounds: newRounds);
  //     }
  //   }
  //   return game.copyWith();
  // }
}
