import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_mode.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';

import '../../helpers/skull_king_games.dart';

void main() {
  group('the number of cards dealt can be chosen', () {
    bool canChoose({
      SkullKingRules rules = SkullKingRules.since2021,
      SkullKingGameMode mode = SkullKingGameMode.regular,
      required int nbPlayers,
    }) => SkullKingGame.canChooseMaxNbCards(rules: rules, mode: mode, nbPlayers: nbPlayers);

    test('with more than six players', () {
      expect(canChoose(nbPlayers: 6), isFalse);
      expect(canChoose(nbPlayers: 7), isTrue);
      expect(canChoose(nbPlayers: 8), isTrue);
      expect(canChoose(nbPlayers: 20), isTrue);
    });

    test('with the rules since 2021 only', () {
      expect(canChoose(rules: SkullKingRules.initial, nbPlayers: 7), isFalse);
    });

    test('in every mode but the one with five cards in every round', () {
      for (final mode in SkullKingGameMode.values) {
        expect(canChoose(mode: mode, nbPlayers: 8), mode != SkullKingGameMode.swiftNSalty, reason: mode.name);
      }
    });

    test('and nine cards are proposed with eight players or more', () {
      expect(SkullKingGame.getDefaultMaxNbCards(7), 10);
      expect(SkullKingGame.getDefaultMaxNbCards(8), 9);
      expect(SkullKingGame.getDefaultMaxNbCards(12), 9);
    });
  });

  group('number of cards of a round', () {
    test('is the one of the mode when the number of cards is not limited', () {
      final game = newSkullKingGame();
      expect(game.parameters.maxNbCards, SkullKingGameParameters.nbMaxCards);
      expect([for (int i = 0; i < 10; i++) game.nbCards(roundIndex: i)], [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    });

    test('is limited to the maximum number of cards', () {
      final game = newSkullKingGame(parameters: const SkullKingGameParameters(maxNbCards: 7));
      expect([for (int i = 0; i < 10; i++) game.nbCards(roundIndex: i)], [1, 2, 3, 4, 5, 6, 7, 7, 7, 7]);
    });

    test('is limited in every mode', () {
      final game = newSkullKingGame(
        parameters: const SkullKingGameParameters(mode: SkullKingGameMode.evenKeeled, maxNbCards: 5),
      );
      expect([for (int i = 0; i < 10; i++) game.nbCards(roundIndex: i)], [2, 2, 4, 4, 5, 5, 5, 5, 5, 5]);
    });
  });
}
