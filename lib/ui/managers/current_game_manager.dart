import 'package:command_it/command_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../data/models/game.dart';
import '../../data/models/game_state.dart';
import '../../data/models/player.dart';
import '../../domain/repositories/current_game_repository.dart';
import '../../domain/repositories/games_repository.dart';
import '../../domain/use_cases/resume_game.dart';
import '../../domain/use_cases/start_game.dart';

final talker = Talker();

class BadCurrentGameException implements Exception {}

class CurrentGameManager {
  final CurrentGameRepository _currentGameRepository;
  final GamesRepository _gamesRepository;

  final StartGame _startGame;
  final ResumeGame _resumeGame;

  final ValueNotifier<GameState?> currentGame = ValueNotifier(null);

  late final Command<void, GameState?> resumeCurrentGame;
  late final Command<Game, GameState?> resumeGame;
  late final Command<StartGameParams, GameState?> startGame;
  late final Command<Game, void> updateGame;
  late final Command<bool, void> endGame;
  late final Command<Player, bool> isPlayerEditable;

  CurrentGameManager(this._currentGameRepository, this._gamesRepository, this._startGame, this._resumeGame) {
    resumeCurrentGame = Command.createAsyncNoParam<GameState?>(() async {
      final state = await _currentGameRepository.get();
      currentGame.value = state;
      if (state != null) {
        talker.debug("Resume current game");
      } else {
        talker.debug("No game to resume");
      }
      return state;
    }, initialValue: null);

    resumeGame = Command.createAsync<Game, GameState?>((gameToResume) async {
      talker.debug("Resume a given game");
      final state = await _resumeGame.execute(gameToResume);
      currentGame.value = state;
      return state;
    }, initialValue: null);

    startGame = Command.createAsync<StartGameParams, GameState?>((params) async {
      talker.debug("Start a game");
      final game = await _startGame.execute(params);
      currentGame.value = game;
      return game;
    }, initialValue: null);

    updateGame = Command.createAsyncNoResult((Game game) => saveCurrentGame(game));

    endGame = Command.createAsyncNoResult((bool saveGame) async {
      talker.debug("End the current game");
      if (currentGame.value != null && currentGame.value!.game != null && saveGame) {
        await _gamesRepository.saveGame(currentGame.value!.game!);
      }
      await _currentGameRepository.clear();
      if (!saveGame) {
        // Abandoned game: nothing to show anymore
        currentGame.value = null;
      }
    });

    isPlayerEditable = Command.createAsync<Player, bool>((player) async {
      final gameState = await _currentGameRepository.get();
      if (gameState != null) {
        return gameState.players.indexWhere((it) => it.name == player.name) < 0;
      }
      return true;
    }, initialValue: false);
  }

  /// Replaces the game of the current game state and persists it.
  ///
  /// The in-memory state is updated synchronously (before the first await), and writes
  /// are issued in call order. A finished game is stored with the games history instead
  /// of the current game slot.
  Future<void> saveCurrentGame(Game game) async {
    final state = currentGame.value;
    if (state == null || state.gameType != game.getGameType()) {
      throw BadCurrentGameException();
    }
    talker.debug("Update current game");
    final updated = state.copyWith(game: game);
    currentGame.value = updated;
    if (game.isFinished()) {
      await _gamesRepository.saveGame(game);
    } else {
      await _currentGameRepository.save(updated);
    }
  }

  /// Ends the current game with its final state: the game is saved in the games history
  /// and removed from the current game slot. The state stays available (finished) for the end screen.
  Future<void> finishGame(Game finished) async {
    talker.debug("Finish the current game");
    final state = currentGame.value;
    if (state == null || state.gameType != finished.getGameType()) {
      throw BadCurrentGameException();
    }
    currentGame.value = state.copyWith(game: finished);
    await _gamesRepository.saveGame(finished);
    await _currentGameRepository.clear();
  }

  void dispose() {
    resumeCurrentGame.dispose();
    resumeGame.dispose();
    startGame.dispose();
    updateGame.dispose();
    endGame.dispose();
    isPlayerEditable.dispose();
  }
}

void registerCurrentGameManager({
  required CurrentGameRepository currentGameRepository,
  required GamesRepository gamesRepository,
  required StartGame startGame,
  required ResumeGame resumeGame,
}) {
  di.registerSingleton<CurrentGameManager>(
    CurrentGameManager(currentGameRepository, gamesRepository, startGame, resumeGame),
    dispose: (m) => m.dispose(),
  );
}
