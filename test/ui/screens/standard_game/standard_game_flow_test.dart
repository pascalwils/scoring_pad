import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_state.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/repositories/current_game_repository.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/game_engines/game_catalog.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_round_ui_mapper.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_round_view_model.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_ui_tools.dart';

import '../../../helpers/fakes.dart';

class FakeCurrentGameRepository extends CurrentGameRepository {
  GameState? state;

  @override
  Future<GameState?> get() async => state;

  @override
  Future<void> save(GameState state) async => this.state = state;

  @override
  Future<void> clear() async => state = null;
}

const _players = [GamePlayer(name: "toto", colorIndex: 0), GamePlayer(name: "titi", colorIndex: 1)];

StandardGame _newGame(GameType type) => GameCatalog().getGameEngine(type)!.createGame(_players) as StandardGame;

void main() {
  group('game creation', () {
    test('each player has its own rounds list', () {
      final game = _newGame(GameType.take5);
      game.rounds[0].add(12);
      expect(game.rounds[0], [0, 12]);
      expect(game.rounds[1], [0]);
    });

    test('Hilo games have the Hilo type', () {
      expect(_newGame(GameType.hilo).getGameType(), GameType.hilo);
    });
  });

  group('StandardGameUiMapper', () {
    test('addNewRound adds a round for every player', () {
      final game = StandardGameUiMapper.addNewRound(_newGame(GameType.take5));
      expect(game.currentRound, 1);
      expect(game.rounds, [
        [0, 0],
        [0, 0],
      ]);
    });

    test('updateGameRound writes the current round, or the given one', () {
      var game = StandardGameUiMapper.addNewRound(_newGame(GameType.take5));
      var data = StandardGameUiTools.computeRoundData(game, 1);
      data = StandardGameUiTools.updateScore(game.parameters, data, 0, 5);
      game = StandardGameUiMapper.updateGameRound(game, data);
      expect(game.rounds, [
        [0, 5],
        [0, 0],
      ]);

      var edited = StandardGameUiTools.computeRoundData(game, 0);
      edited = StandardGameUiTools.updateScore(game.parameters, edited, 1, 7);
      game = StandardGameUiMapper.updateGameRound(game, edited, roundIndex: 0);
      expect(game.rounds, [
        [0, 5],
        [7, 0],
      ]);
    });

    test('computeRoundData of a past round uses that round', () {
      final game = _newGame(GameType.take5).copyWith(
        currentRound: 2,
        rounds: [
          [3, 4, 5],
          [1, 2, 0],
        ],
      );
      final data = StandardGameUiTools.computeRoundData(game, 1);
      expect(data.total, 6);
      expect(data.players.map((p) => p.roundScore), [4, 2]);
      expect(data.players.map((p) => p.totalScore), [3, 1]);
    });

    test('finishGame keeps the played current round', () {
      var game = _newGame(GameType.take5).copyWith(rounds: [
        [8],
        [0],
      ]);
      final finished = StandardGameUiMapper.finishGame(game, canEndCurrentRound: true)!;
      expect(finished.finished, isTrue);
      expect(finished.currentRound, 1);
      expect(finished.rounds[0], [8]);
      final toto = StandardGameUiTools.computeScoresFromGame(finished).scores.firstWhere((s) => s.player.name == "toto");
      expect(toto.scores, [0, 8]);
    });

    test('finishGame drops an empty round that has just been started', () {
      final game = StandardGameUiMapper.addNewRound(
        _newGame(GameType.take5).copyWith(rounds: [
          [8],
          [2],
        ]),
      );
      final finished = StandardGameUiMapper.finishGame(game, canEndCurrentRound: true)!;
      expect(finished.finished, isTrue);
      expect(finished.currentRound, 1);
      expect(finished.rounds, [
        [8],
        [2],
      ]);
    });

    test('finishGame discards a game with nothing played', () {
      expect(StandardGameUiMapper.finishGame(_newGame(GameType.take5), canEndCurrentRound: true), isNull);
    });
  });

  group('CurrentGameManager + view model', () {
    late FakeCurrentGameRepository currentRepository;
    late FakeGamesRepository gamesRepository;
    late CurrentGameManager manager;

    setUp(() async {
      currentRepository = FakeCurrentGameRepository();
      gamesRepository = FakeGamesRepository();
      manager = CurrentGameManager(
        currentRepository,
        gamesRepository,
        StartGame(currentRepository),
        ResumeGame(currentRepository),
      );
      await manager.startGame.runAsync(StartGameParams(GameType.take5, _players));
    });

    test('scores are persisted at every change, then a new round starts', () async {
      final viewModel = StandardGameRoundViewModel(manager);
      expect(viewModel.uiState.value!.currentRound, 0);

      viewModel.updateRoundScore(0, 5);
      // UI follows synchronously, and the game is saved
      expect(viewModel.uiState.value!.roundData.players[0].roundScore, 5);
      await Future<void>.delayed(Duration.zero);
      expect((currentRepository.state!.game as StandardGame).rounds[0], [5]);

      await viewModel.nextRound.runAsync();
      expect(viewModel.uiState.value!.currentRound, 1);
      final toto = viewModel.uiState.value!.scoreState.scores.firstWhere((s) => s.player.name == "toto");
      expect(toto.scores, [0, 5]);
      expect((currentRepository.state!.game as StandardGame).rounds[0], [5, 0]);

      viewModel.updateRoundScore(1, 3);
      expect(viewModel.uiState.value!.roundData.players[1].roundScore, 3);
      viewModel.dispose();
    });

    test('ending a game saves it as finished and clears the current game', () async {
      final viewModel = StandardGameRoundViewModel(manager);
      viewModel.updateRoundScore(0, 5);
      await Future<void>.delayed(Duration.zero);

      final finished = await viewModel.endGame.runAsync();

      expect(finished!.isFinished(), isTrue);
      final saved = await gamesRepository.getAll();
      expect(saved, hasLength(1));
      expect(saved.first.isFinished(), isTrue);
      expect((saved.first as StandardGame).currentRound, 1);
      expect(currentRepository.state, isNull);
      // The end screen can still read it, but it cannot be continued
      expect(manager.currentGame.value!.isInProgress(), isFalse);
      viewModel.dispose();
    });

    test('ending a game with nothing played abandons it', () async {
      final viewModel = StandardGameRoundViewModel(manager);

      final finished = await viewModel.endGame.runAsync();

      expect(finished, isNull);
      expect(await gamesRepository.getAll(), isEmpty);
      expect(currentRepository.state, isNull);
      expect(manager.currentGame.value, isNull);
      viewModel.dispose();
    });

    test('editing a round of a finished game updates the saved game', () async {
      final viewModel = StandardGameRoundViewModel(manager);
      viewModel.updateRoundScore(0, 5);
      await viewModel.endGame.runAsync();

      final game = manager.currentGame.value!.game as StandardGame;
      var data = StandardGameUiTools.computeRoundData(game, 0);
      data = StandardGameUiTools.updateScore(game.parameters, data, 0, 9);
      await manager.saveCurrentGame(StandardGameUiMapper.updateGameRound(game, data, roundIndex: 0));

      final saved = (await gamesRepository.getAll()).single as StandardGame;
      expect(saved.rounds[0], [9]);
      expect(currentRepository.state, isNull);
      viewModel.dispose();
    });

    test('saving a game of another type is rejected', () async {
      final other = _newGame(GameType.hilo);
      expect(() => manager.saveCurrentGame(other), throwsA(isA<BadCurrentGameException>()));
    });
  });
}
