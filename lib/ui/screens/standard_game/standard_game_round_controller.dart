import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

import '../../../data/models/game.dart';
import '../../../data/models/game_state.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../../data/models/standard/standard_game_parameters.dart';
import '../../../domain/repositories/games_repository.dart';
import '../../managers/current_game_manager.dart';
import 'standard_game_round_view_model.dart';
import 'standard_game_ui_tools.dart';

final talker = Talker();

class NoCurrentGameException implements Exception {}

class StandardGameRoundController {
  final CurrentGameManager _currentGameManager;
  final GamesRepository _gamesRepository;

  final viewModel = ValueNotifier<StandardGameRoundViewModel?>(null);

  late final Command<void, void> initialize;
  late final Command<void, void> nextRound;
  late final Command<void, Game?> endGame;

  StandardGameParameters? _parameters;
  GameState? _currentGame;

  StandardGameRoundController(this._currentGameManager, this._gamesRepository) {
    _currentGameManager.currentGame.map((game) {
      _currentGame = game;
      assert(_currentGame != null && _currentGame!.game != null);
      _updateFromGame(_currentGame!.game as StandardGame);
    });

    nextRound = Command.createAsyncNoParamNoResult(() async {
      // final newRoundIndex = state.value!.currentRound + 1;
      // final roundTotal = 0;
      // state.value = state.value!.copyWith(
      //   currentRound: newRoundIndex,
      //   players: players,
      //   roundTotal: roundTotal,
      //   isGameEnd: false,
      //   canEndCurrentRound: StandardGameUiTools.computeCanEndCurrentRound(_parameters!, roundTotal),
      //   remainder: _parameters!.roundScoreDefined ? _parameters!.roundScore - roundTotal : null,
      // );
    });

    endGame = Command.createAsyncNoParam<Game?>(() async {
      if (viewModel.value != null) {
        final stateValue = viewModel.value!;
        if (stateValue.currentRound > 0 || (!stateValue.isEmpty() && stateValue.canEndCurrentRound)) {
          final finished = StandardGameUiTools.updateGameFromViewModel(_currentGame!.game as StandardGame, stateValue);
          _currentGame = null;
          await _gamesRepository.saveGame(finished);
          return finished;
        } else {
          // await _currentGameRepository.clear();
          return null;
        }
      } else {
        throw NoCurrentGameException();
      }
    }, initialValue: null);
  }

  void dispose() {
    initialize.dispose();
    nextRound.dispose();
    endGame.dispose();
  }

  void _updateFromGame(StandardGame game) {
    _parameters = game.parameters;
    viewModel.value = StandardGameRoundViewModel.fromGame(game);
  }

  void updateRoundScore(int playerIndex, int newScore) {
    if (viewModel.value == null) {
      throw NoCurrentGameException();
    }

    final newRoundData = StandardGameUiTools.updateScore(
      _parameters!,
      viewModel.value!.roundData,
      playerIndex,
      newScore,
    );
    viewModel.value = viewModel.value!.copyWith(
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
