import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/screens/skull_king/skull_king_round_view_model.dart';
import 'package:scoring_pad/ui/screens/skull_king/skull_king_ui_mapper.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/skull_king_games.dart';

typedef F = SkullKingRoundField;

const _rules2021 = SkullKingGameParameters(rules: SkullKingRules.since2021);

void main() {
  group('SkullKingUiMapper', () {
    test('the game ends on the last round only', () {
      final game = newSkullKingGame();
      expect(game.nbRounds(), 10);
      expect(SkullKingUiMapper.fromGame(game).isGameEnd, isFalse);
      expect(SkullKingUiMapper.fromGame(game.copyWith(currentRound: 8)).isGameEnd, isFalse);
      expect(SkullKingUiMapper.fromGame(game.copyWith(currentRound: 9)).isGameEnd, isTrue);
    });

    test('updating a field computes again the score of the round and the tricks won', () {
      final game = newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 2); // 3 cards
      var data = SkullKingUiMapper.computeRoundData(game, 2);
      expect(data.players[0].roundScore, 30); // bid 0, won 0: 10 per card

      data = SkullKingUiMapper.updateScore(data, 0, F.bids, 2);
      expect(data.players[0].roundScore, -20); // bid 2, won 0
      data = SkullKingUiMapper.updateScore(data, 0, F.won, 2);
      data = SkullKingUiMapper.updateScore(data, 1, F.won, 1);

      expect(data.players[0].roundScore, 40);
      expect(data.nbWon, 3);
      expect(data.players[1].roundScore, -30); // bid 0 but won a trick: -10 per card of the round
    });

    test('the cannonball changes the score of the round', () {
      final game = newSkullKingGame(
        parameters: const SkullKingGameParameters(
          rules: SkullKingRules.since2021,
          rascalScore: true,
          rascalCannonball: true,
        ),
      ).copyWith(currentRound: 4); // 5 cards
      var data = SkullKingUiMapper.computeRoundData(game, 4);
      expect(data.players[0].roundScore, 50);

      data = SkullKingUiMapper.updateCannonBall(data, 0, true);
      expect(data.players[0].roundScore, 75);
      expect(data.players[0].round.cannonball, isTrue);
    });

    test('the initial rounds are kept for an edition only', () {
      var game = newSkullKingGame();
      game = withRound(game, 0, 0, skullKingRound(bids: 1, won: 1)).copyWith(currentRound: 1);

      expect(SkullKingUiMapper.computeRoundData(game, 0).players[0].initialRound, isNull);
      final edition = SkullKingUiMapper.computeRoundData(game, 0, keepInitialRound: true);
      expect(edition.players[0].initialRound, skullKingRound(bids: 1, won: 1));

      final edited = SkullKingUiMapper.updateScore(edition, 0, F.won, 0);
      expect(edited.players[0].initialRound, skullKingRound(bids: 1, won: 1));
      expect(edited.players[0].round.getValue(F.won), 0);
    });

    test('writes a round of the game, at the given index', () {
      final game = newSkullKingGame().copyWith(currentRound: 2);
      var data = SkullKingUiMapper.computeRoundData(game, 0);
      data = SkullKingUiMapper.updateScore(data, 1, F.bids, 1);

      final edited = SkullKingUiMapper.updateGameRound(game: game, data: data, roundIndex: 0);

      expect(edited.playerGames[1].rounds[0].getValue(F.bids), 1);
      expect(edited.playerGames[1].rounds[2].getValue(F.bids), 0);
      expect(edited.currentRound, 2);
    });

    test('a new round only moves to the next round', () {
      final game = newSkullKingGame();
      final next = SkullKingUiMapper.addNewRound(withRound(game, 0, 0, skullKingRound(bids: 1, won: 1)));
      expect(next.currentRound, 1);
      expect(next.playerGames[0].rounds[0].getValue(F.won), 1);
    });

    test('a finished game counts the current round when it was played', () {
      var game = newSkullKingGame().copyWith(currentRound: 2);
      game = withRound(game, 0, 2, skullKingRound(bids: 1, won: 1));

      final finished = SkullKingUiMapper.finishGame(game)!;

      expect(finished.finished, isTrue);
      expect(finished.currentRound, 3);
    });

    test('a finished game ignores a round that was just started', () {
      final game = newSkullKingGame().copyWith(currentRound: 4);

      final finished = SkullKingUiMapper.finishGame(game)!;

      expect(finished.finished, isTrue);
      expect(finished.currentRound, 4);
    });

    test('a game with nothing played is not worth saving', () {
      expect(SkullKingUiMapper.finishGame(newSkullKingGame()), isNull);
    });

    test('the scores of a finished game include its last round', () {
      var game = newSkullKingGame().copyWith(currentRound: 1);
      game = withRound(game, 0, 0, skullKingRound(bids: 1, won: 1));
      game = withRound(game, 0, 1, skullKingRound(bids: 2, won: 2));
      game = withRound(game, 1, 1, skullKingRound(bids: 1, won: 0));
      final finished = SkullKingUiMapper.finishGame(game)!;

      final scores = SkullKingUiMapper.computeScoreState(finished).scores;

      expect(scores.first.player.name, "toto");
      expect(scores.first.scores, [0, 20, 60]);
    });
  });

  group('SkullKingRoundViewModel', () {
    late FakeCurrentGameRepository currentRepository;
    late FakeGamesRepository gamesRepository;
    late CurrentGameManager manager;
    late SkullKingRoundViewModel viewModel;

    Future<void> startGame([SkullKingGame? game]) async {
      await manager.resumeGame.runAsync(game ?? newSkullKingGame(parameters: _rules2021));
      viewModel = SkullKingRoundViewModel(manager);
    }

    setUp(() {
      currentRepository = FakeCurrentGameRepository();
      gamesRepository = FakeGamesRepository();
      manager = CurrentGameManager(
        currentRepository,
        gamesRepository,
        StartGame(currentRepository),
        ResumeGame(currentRepository),
      );
    });

    tearDown(() => viewModel.dispose());

    test('the changes are saved at once', () async {
      await startGame();
      expect(viewModel.uiState.value!.currentRound, 0);

      viewModel.updateField(0, F.bids, 1);
      viewModel.updateField(0, F.won, 1);

      // The UI follows synchronously
      expect(viewModel.uiState.value!.roundData.players[0].roundScore, 20);
      await Future<void>.delayed(Duration.zero);
      final saved = currentRepository.state!.game as SkullKingGame;
      expect(saved.playerGames[0].rounds[0].getValue(F.won), 1);
    });

    test('the next round keeps the scores of the previous ones', () async {
      await startGame();
      viewModel.updateField(0, F.bids, 1);
      viewModel.updateField(0, F.won, 1);

      await viewModel.nextRound.runAsync();

      expect(viewModel.uiState.value!.currentRound, 1);
      expect(viewModel.uiState.value!.roundData.players[0].totalScore, 20);
      expect(viewModel.uiState.value!.scoreState.scores.first.scores, [0, 20]);
    });

    test('there is no round after the last one', () async {
      await startGame(newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 9));
      expect(viewModel.uiState.value!.isGameEnd, isTrue);

      await viewModel.nextRound.runAsync();

      expect(viewModel.uiState.value!.currentRound, 9);
    });

    test('ending the game saves it as finished in the history', () async {
      await startGame();
      viewModel.updateField(0, F.bids, 1);
      viewModel.updateField(0, F.won, 1);
      await Future<void>.delayed(Duration.zero);

      final finished = await viewModel.endGame.runAsync();

      expect(finished!.isFinished(), isTrue);
      final saved = (await gamesRepository.getAll()).single as SkullKingGame;
      expect(saved.finished, isTrue);
      expect(saved.currentRound, 1);
      expect(currentRepository.state, isNull);
      expect(manager.currentGame.value!.isInProgress(), isFalse);
    });

    test('ending the game before the last round is possible', () async {
      await startGame(newSkullKingGame(parameters: _rules2021).copyWith(currentRound: 3));
      viewModel.updateField(1, F.won, 2);

      final finished = await viewModel.endGame.runAsync() as SkullKingGame;

      expect(finished.finished, isTrue);
      expect(finished.currentRound, 4);
    });

    test('ending a game with nothing played abandons it', () async {
      await startGame();

      final finished = await viewModel.endGame.runAsync();

      expect(finished, isNull);
      expect(await gamesRepository.getAll(), isEmpty);
      expect(currentRepository.state, isNull);
      expect(manager.currentGame.value, isNull);
    });

    test('editing a round of a finished game updates the history', () async {
      await startGame();
      viewModel.updateField(0, F.bids, 1);
      viewModel.updateField(0, F.won, 1);
      await viewModel.endGame.runAsync();

      final game = manager.currentGame.value!.game as SkullKingGame;
      var data = SkullKingUiMapper.computeRoundData(game, 0, keepInitialRound: true);
      data = SkullKingUiMapper.updateScore(data, 0, F.won, 0);
      await manager.saveCurrentGame(SkullKingUiMapper.updateGameRound(game: game, data: data, roundIndex: 0));

      final saved = (await gamesRepository.getAll()).single as SkullKingGame;
      expect(saved.playerGames[0].rounds[0].getValue(F.won), 0);
      expect(currentRepository.state, isNull);
    });
  });
}
