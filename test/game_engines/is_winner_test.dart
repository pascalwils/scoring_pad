import 'package:scoring_pad/game_engines/game_params.dart';
import 'package:scoring_pad/game_engines/take5_game_engine.dart';
import 'package:scoring_pad/game_engines/skull_king_game_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';

import '../helpers/skull_king_games.dart';

const _toto = Player(name: "toto");
const _titi = Player(name: "titi");
const _tata = Player(name: "tata");

StandardGame _take5(List<int> scores, {bool finished = true}) => Take5GameEngine()
    .createGame(GameParams(players: skullKingPlayers))
    .copyWith(
      finished: finished,
      currentRound: 1,
      rounds: [
        for (final score in scores) [score],
      ],
    );

void main() {
  group('standard games (the lowest score wins at Take 5)', () {
    final engine = Take5GameEngine();

    test('a single winner', () {
      final game = _take5([12, 30, 7]);
      expect(engine.isWinner(game, _tata), isTrue);
      expect(engine.isWinner(game, _toto), isFalse);
      expect(engine.isWinner(game, _titi), isFalse);
    });

    test('players that are tied are all winners', () {
      final game = _take5([7, 30, 7]);
      expect(engine.isWinner(game, _toto), isTrue);
      expect(engine.isWinner(game, _tata), isTrue);
      expect(engine.isWinner(game, _titi), isFalse);
    });

    test('nobody wins a game that is not finished, nor a player that is not in the game', () {
      expect(engine.isWinner(_take5([7, 30, 7], finished: false), _toto), isFalse);
      expect(engine.isWinner(_take5([7, 30, 7]), const Player(name: "nobody")), isFalse);
    });
  });

  group('Skull King', () {
    final engine = SkullKingGameEngine();
    const parameters = SkullKingGameParameters(rules: SkullKingRules.since2021);

    test('players that are tied are all winners', () {
      // Nobody bid nor took a trick: everybody scores 10 points, except tata who loses 10
      var game = newSkullKingGame(parameters: parameters).copyWith(currentRound: 1, finished: true);
      game = withRound(game, 2, 0, skullKingRound(bids: 1));

      expect(engine.isWinner(game, _toto), isTrue);
      expect(engine.isWinner(game, _titi), isTrue);
      expect(engine.isWinner(game, _tata), isFalse);
    });

    test('a single winner', () {
      var game = newSkullKingGame(parameters: parameters).copyWith(currentRound: 1, finished: true);
      game = withRound(game, 1, 0, skullKingRound(bids: 1, won: 1));

      expect(engine.isWinner(game, _titi), isTrue);
      expect(engine.isWinner(game, _toto), isFalse);
    });

    test('nobody wins a game that is not finished, nor a player that is not in the game', () {
      final game = newSkullKingGame(parameters: parameters).copyWith(currentRound: 1);
      expect(engine.isWinner(game, _toto), isFalse);
      expect(engine.isWinner(game.copyWith(finished: true), const Player(name: "nobody")), isFalse);
    });
  });
  group('a game of another kind than the one of the engine', () {
    final take5 = Take5GameEngine();
    final skullKing = SkullKingGameEngine();
    final standardGame = _take5([7, 30, 7]);
    final skullKingGame = newSkullKingGame(parameters: const SkullKingGameParameters(rules: SkullKingRules.since2021))
        .copyWith(currentRound: 1, finished: true);

    test('has no total scores and no winner instead of failing', () {
      expect(take5.totalScoresOf(skullKingGame), isNull);
      expect(skullKing.totalScoresOf(standardGame), isNull);
      expect(take5.isWinnerOf(skullKingGame, _toto), isFalse);
      expect(skullKing.isWinnerOf(standardGame, _toto), isFalse);
    });

    test('is scored by its own engine', () {
      expect(take5.totalScoresOf(standardGame), [7, 30, 7]);
      expect(take5.isWinnerOf(standardGame, _toto), isTrue);
      expect(skullKing.totalScoresOf(skullKingGame), isNotNull);
    });
  });
}
