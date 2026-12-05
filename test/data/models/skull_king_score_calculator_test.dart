import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_score_calculator.dart';

import '../../helpers/skull_king_games.dart';

typedef F = SkullKingRoundField;

void main() {
  group('Skull King scoring (examples of the rules)', () {
    final calculator = Since2021SkullKingScoreCalculator();

    test('bid one or more, correct: 20 points per trick', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3), 5), 60);
    });

    test('bid one or more, wrong: 10 points lost per trick of difference', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4), 5), -20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 2), 5), -10);
    });

    test('bid zero, correct: 10 points per card of the round', () {
      expect(calculator.getScoreForRound(skullKingRound(), 7), 70);
    });

    test('bid zero, wrong: 10 points lost per card of the round', () {
      expect(calculator.getScoreForRound(skullKingRound(won: 2), 9), -90);
    });

    test('bonus points with a correct bid', () {
      final round = skullKingRound(
        bids: 2,
        won: 2,
        others: {
          F.standard14: 2, // 10 each
          F.black14: 1, // 20
          F.mermaids: 1, // 20
          F.pirates: 1, // 30
          F.skullKing: 1, // 40
          F.loots: 1, // 20
        },
      );
      expect(calculator.getScoreForRound(round, 5), 40 + 20 + 20 + 20 + 30 + 40 + 20);
    });

    test('the wager of the Rascal of Roatan is earned with a correct bid and lost otherwise', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1, others: {F.rascalBid: 20}), 5), 40);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 2, others: {F.rascalBid: 20}), 5), -30);
    });
  });

  group('nearly win (off by one trick)', () {
    test('with the Skull King scoring it is a loss like any other', () {
      final calculator = Since2021SkullKingScoreCalculator();
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 2), 5), -10);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 4), 5), -10);
      expect(calculator.getScoreForRound(skullKingRound(won: 1), 5), -50);
    });

    test('with the initial rules it is a loss like any other', () {
      final calculator = InitialSkullKingScoreCalculator();
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 1), 5), -10);
    });

    test("with the Rascal's scoring the player earns half of the points", () {
      final calculator = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: false);
      // 6 cards: 60 points of potential, 30 for a glancing blow
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 2), 6), 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 4), 6), 30);
      expect(calculator.getScoreForRound(skullKingRound(won: 1), 6), 30);
      // Two tricks or more away: nothing
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 1), 6), 0);
    });
  });

  group('2025 expansion pack', () {
    final calculator = Since2021SkullKingScoreCalculator();

    test('each card is worth its points with a correct bid', () {
      int score(F field, int count) =>
          calculator.getScoreForRound(skullKingRound(bids: 1, won: 1, others: {field: count}), 5) - 20;

      expect(score(F.expansion8, 2), 2 * Since2021SkullKingScoreCalculator.pointsFor8s);
      expect(score(F.firstMate, 1), Since2021SkullKingScoreCalculator.pointsForFirstMate);
      expect(score(F.seaMonsters, 2), 2 * Since2021SkullKingScoreCalculator.pointsForSeaMonsters);
    });

    test('the 7s remove points', () {
      final round = skullKingRound(bids: 1, won: 1, others: {F.expansion7: 2});
      expect(calculator.getScoreForRound(round, 5), 20 - 2 * Since2021SkullKingScoreCalculator.pointsFor7s);
    });

    test('they are only counted with a correct bid', () {
      final others = {F.expansion7: 1, F.expansion8: 1, F.firstMate: 1, F.seaMonsters: 1};
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 2, others: others), 5), -10);
    });

    test('they are added to the other bonus points', () {
      final round = skullKingRound(bids: 2, won: 2, others: {F.pirates: 1, F.mermaids: 1, F.firstMate: 1});
      expect(calculator.getScoreForRound(round, 5), 40 + 30 + 20 + 30);
    });

    test("with the Rascal's scoring they follow the other bonus points: all, half, none", () {
      final rascal = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: false);
      final bonuses = {F.firstMate: 1, F.seaMonsters: 1}; // 50 points
      expect(rascal.getScoreForRound(skullKingRound(bids: 2, won: 2, others: bonuses), 4), 40 + 50);
      expect(rascal.getScoreForRound(skullKingRound(bids: 2, won: 3, others: bonuses), 4), (40 + 50) ~/ 2);
      expect(rascal.getScoreForRound(skullKingRound(bids: 2, won: 4, others: bonuses), 4), 0);
    });
  });

  group('free adjustment of the points ("adjustment" field)', () {
    test('it applies whether the bid is correct or not', () {
      final calculator = Since2021SkullKingScoreCalculator();
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 2, others: {F.adjustment: 30}), 5), 40 + 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 3, others: {F.adjustment: 30}), 5), -10 + 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 5, others: {F.adjustment: 30}), 5), -30 + 30);
    });

    test('it can remove points', () {
      final calculator = Since2021SkullKingScoreCalculator();
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 2, others: {F.adjustment: -20}), 5), 40 - 20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4, others: {F.adjustment: -20}), 5), -20 - 20);
    });

    test("with the Rascal's scoring it is never halved nor cancelled", () {
      final calculator = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: true);
      final adjustment = {F.adjustment: 30};
      // 4 cards: 40 points of potential
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 2, others: adjustment), 4), 40 + 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 3, others: adjustment), 4), 20 + 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4, others: adjustment), 4), 0 + 30);
      // The cannonball: nothing but a direct hit, but the adjustment stays
      expect(
        calculator.getScoreForRound(skullKingRound(bids: 2, won: 3, cannonball: true, others: adjustment), 4),
        30,
      );
      expect(
        calculator.getScoreForRound(skullKingRound(bids: 2, won: 2, cannonball: true, others: adjustment), 4),
        60 + 30,
      );
    });

    test("with the Rascal's scoring it can remove points on a missed round", () {
      final calculator = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: false);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4, others: {F.adjustment: -20}), 4), -20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4, others: {F.adjustment: -20, F.rascalBid: 10}), 4), -30);
    });
  });

  group('initial rules', () {
    final calculator = InitialSkullKingScoreCalculator();

    test('the Skull King captured is worth 50 points', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1, others: {F.skullKing: 1}), 3), 70);
    });

    test('the pirates are worth 30 points', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1, others: {F.pirates: 2}), 3), 80);
    });
  });

  group("Rascal's scoring", () {
    final calculator = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: false);

    test('a direct hit earns all the potential points, whatever the bid', () {
      // 3 cards: 30 points of potential
      expect(calculator.getScoreForRound(skullKingRound(), 3), 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1), 3), 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 2), 3), 30);
    });

    test('a glancing blow earns half of them, and a complete miss none', () {
      // 4 cards: 40 points of potential
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1), 4), 40);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 0), 4), 20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 2), 4), 20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 4, won: 2), 4), 0);
    });

    test('the bonus points follow: all, half, none', () {
      final bonuses = {F.mermaids: 1, F.black14: 1}; // 40 points
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 2, others: bonuses), 4), 40 + 40);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 3, others: bonuses), 4), 20 + 20);
      expect(calculator.getScoreForRound(skullKingRound(bids: 2, won: 4, others: bonuses), 4), 0);
    });

    test('the wager is earned with a correct bid and lost otherwise', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 1, others: {F.rascalBid: 10}), 4), 50);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 2, others: {F.rascalBid: 10}), 4), 20 - 10);
      expect(calculator.getScoreForRound(skullKingRound(bids: 1, won: 3, others: {F.rascalBid: 10}), 4), -10);
    });

    test('the cannonball is ignored when it is not enabled', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3, cannonball: true), 6), 60);
    });
  });

  group("Rascal's scoring with the cannonball", () {
    final calculator = Since2021RascalSkullKingScoreCalculator(cannonballEnabled: true);

    test('grapeshot: standard Rascal scoring', () {
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3, cannonball: false), 6), 60);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 4, cannonball: false), 6), 30);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3), 6), 60);
    });

    test('cannonball: 15 points per card if the bid is correct, nothing otherwise', () {
      // Example of the rules: 6 cards, bid 3
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3, cannonball: true), 6), 90);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 4, cannonball: true), 6), 0);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 1, cannonball: true), 6), 0);
    });

    test('cannonball: the bonus points need a correct bid', () {
      final bonuses = {F.mermaids: 1};
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 3, cannonball: true, others: bonuses), 6), 110);
      expect(calculator.getScoreForRound(skullKingRound(bids: 3, won: 4, cannonball: true, others: bonuses), 6), 0);
    });
  });

  group('choosing the calculator', () {
    test('initial rules', () {
      expect(
        getSkullKingScoreCalculator(const SkullKingGameParameters(rules: SkullKingRules.initial)),
        isA<InitialSkullKingScoreCalculator>(),
      );
    });

    test('the Rascal options do not apply to the initial rules', () {
      expect(
        getSkullKingScoreCalculator(
          const SkullKingGameParameters(rules: SkullKingRules.initial, rascalScore: true, rascalCannonball: true),
        ),
        isA<InitialSkullKingScoreCalculator>(),
      );
    });

    test('rules since 2021', () {
      final calculator = getSkullKingScoreCalculator(const SkullKingGameParameters(rules: SkullKingRules.since2021));
      expect(calculator, isA<Since2021SkullKingScoreCalculator>());
      expect(calculator, isNot(isA<Since2021RascalSkullKingScoreCalculator>()));
    });

    test("rules since 2021 with the Rascal's scoring", () {
      final calculator = getSkullKingScoreCalculator(
        const SkullKingGameParameters(rules: SkullKingRules.since2021, rascalScore: true),
      );
      expect(calculator, isA<Since2021RascalSkullKingScoreCalculator>());
    });
  });

  group('score of a game', () {
    test('adds the rounds up to the given one', () {
      var game = newSkullKingGame(parameters: const SkullKingGameParameters(rules: SkullKingRules.since2021));
      game = withRound(game, 0, 0, skullKingRound(bids: 1, won: 1)); // 1 card: 20
      game = withRound(game, 0, 1, skullKingRound(bids: 1, won: 0)); // 2 cards: -10
      game = withRound(game, 0, 2, skullKingRound()); // 3 cards: 30
      final calculator = getSkullKingScoreCalculator(game.parameters);

      expect(calculator.getScore(game: game, playerIndex: 0, toRoundIndex: -1), 0);
      expect(calculator.getScore(game: game, playerIndex: 0, toRoundIndex: 0), 20);
      expect(calculator.getScore(game: game, playerIndex: 0, toRoundIndex: 1), 10);
      expect(calculator.getScore(game: game, playerIndex: 0, toRoundIndex: 2), 40);
    });

    test('with 8 players the number of cards is limited to 9', () {
      final players = List.generate(8, (i) => skullKingPlayers[0].copyWith(name: "p$i"));
      final game = newSkullKingGame(players: players);
      expect(game.nbCards(roundIndex: 8), 9);
      expect(game.nbCards(roundIndex: 9), 9);
      expect(newSkullKingGame().nbCards(roundIndex: 9), 10);
    });
  });
}
