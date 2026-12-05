import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';

import 'skull_king_game.dart';
import 'skull_king_player_round.dart';
import 'skull_king_rules.dart';
import 'skull_king_round_field.dart';

abstract class SkullKingScoreCalculator {
  static const pointsForWonBids = 20;
  static const pointsForLostBids = 10;
  static const pointsPerWonRound = 10;
  static const pointsForPirate = 30;

  int getScore({required SkullKingGame game, required int playerIndex, int? toRoundIndex}) {
    int result = 0;
    toRoundIndex = toRoundIndex ?? game.currentRound;
    for (int i = 0; i <= toRoundIndex; i++) {
      final round = game.playerGames[playerIndex].getRound(i);
      result += getScoreForRound(round, game.nbCards(roundIndex: i));
    }
    return result;
  }

  int getScoreForRound(SkullKingPlayerRound round, int nbCards) {
    final bids = round.getValue(SkullKingRoundField.bids);
    final won = round.getValue(SkullKingRoundField.won);
    return bids == won ? _getScoreForWin(round, bids, nbCards) : _getScoreForLose(round, bids, nbCards);
  }

  int _getScoreForWin(SkullKingPlayerRound round, int bids, int nbCards) {
    int result = 0;
    if (bids == 0) {
      result += nbCards * pointsPerWonRound;
    } else {
      result += bids * pointsForWonBids;
    }
    result += round.getValue(SkullKingRoundField.pirates) * pointsForPirate;
    result += _getSpecificWinScoreForRound(round);
    return result;
  }

  /// Off by one or by more: 10 points are lost for each trick of difference
  /// (for each card of the round when bidding zero).
  int _getScoreForLose(SkullKingPlayerRound round, int bids, int nbCards) {
    int result = 0;
    if (bids == 0) {
      result -= nbCards * pointsForLostBids;
    } else {
      result -= (bids - round.getValue(SkullKingRoundField.won)).abs() * pointsForLostBids;
    }
    result -= _getSpecificLostScoreForRound(round);
    return result;
  }

  int _getSpecificWinScoreForRound(SkullKingPlayerRound round);

  int _getSpecificLostScoreForRound(SkullKingPlayerRound round) {
    return 0;
  }
}

class InitialSkullKingScoreCalculator extends SkullKingScoreCalculator {
  static const pointsForSkullKing = 50;

  @override
  int _getSpecificWinScoreForRound(SkullKingPlayerRound round) {
    return round.getValue(SkullKingRoundField.skullKing) * pointsForSkullKing;
  }
}

class Since2021SkullKingScoreCalculator extends SkullKingScoreCalculator {
  static const pointsForMermaid = 20;
  static const pointsForLoot = 20;
  static const pointsForStandard14 = 10;
  static const pointsForBlack14 = 20;
  static const pointsForSkullKing = 40;
  static const pointsFor7s = 5;
  static const pointsFor8s = 5;
  static const pointsForFirstMate = 30;
  static const pointsForSeaMonsters = 20;

  /// Bonus points of the rules, earned with a correct bid (all of them for a direct hit with the Rascal's scoring).
  /// It is neither the wager of the Rascal of Roatan, nor the free adjustment of the points, see below.
  int getBonusPoints(SkullKingPlayerRound round) {
    int result = 0;
    result += round.getValue(SkullKingRoundField.pirates) * SkullKingScoreCalculator.pointsForPirate;
    result += round.getValue(SkullKingRoundField.skullKing) * pointsForSkullKing;
    result += round.getValue(SkullKingRoundField.mermaids) * pointsForMermaid;
    result += round.getValue(SkullKingRoundField.loots) * pointsForLoot;
    result += round.getValue(SkullKingRoundField.standard14) * pointsForStandard14;
    result += round.getValue(SkullKingRoundField.black14) * pointsForBlack14;
    result -= round.getValue(SkullKingRoundField.expansion7) * pointsFor7s;
    result += round.getValue(SkullKingRoundField.expansion8) * pointsFor8s;
    result += round.getValue(SkullKingRoundField.firstMate) * pointsForFirstMate;
    result += round.getValue(SkullKingRoundField.seaMonsters) * pointsForSeaMonsters;
    return result;
  }

  /// Points added to, or removed from, a player by the other players for house rules, outside of the rules.
  /// They always apply as they are: whether the bid is correct or not, with any scoring.
  int getAdjustment(SkullKingPlayerRound round) => round.getValue(SkullKingRoundField.adjustment);

  /// Points bet by the Rascal of Roatan: earned if the bid is correct, lost otherwise
  int getWager(SkullKingPlayerRound round) => round.getValue(SkullKingRoundField.rascalBid);

  @override
  int _getSpecificWinScoreForRound(SkullKingPlayerRound round) {
    // The pirates are already counted by the common part of the score
    return getBonusPoints(round) -
        round.getValue(SkullKingRoundField.pirates) * SkullKingScoreCalculator.pointsForPirate +
        getWager(round) +
        getAdjustment(round);
  }

  @override
  int _getSpecificLostScoreForRound(SkullKingPlayerRound round) {
    // Subtracted by the common part of the score: the wager is lost, the adjustment is kept
    return getWager(round) - getAdjustment(round);
  }
}

/// The Rascal's scoring: every player has the same potential points, 10 per card of the round
/// (15 with the cannonball), whatever the bid. A direct hit earns all of them and all the bonus points,
/// a glancing blow (off by one) half of them, and a complete miss none.
/// With the cannonball, anything but a direct hit earns nothing.
/// The wager is lost unless the bid is correct, and the free adjustment of the points always applies.
class Since2021RascalSkullKingScoreCalculator extends Since2021SkullKingScoreCalculator {
  static const pointsPerCard = 10;
  static const pointsPerCardWithCannonball = 15;

  /// True if the player can choose between grapeshot and cannonball
  final bool cannonballEnabled;

  Since2021RascalSkullKingScoreCalculator({required this.cannonballEnabled});

  @override
  int getScoreForRound(SkullKingPlayerRound round, int nbCards) {
    final difference = (round.getValue(SkullKingRoundField.bids) - round.getValue(SkullKingRoundField.won)).abs();
    final cannonball = cannonballEnabled && (round.cannonball ?? false);
    final bonuses = getBonusPoints(round);
    final wager = getWager(round);
    final adjustment = getAdjustment(round);

    if (difference == 0) {
      return nbCards * (cannonball ? pointsPerCardWithCannonball : pointsPerCard) + bonuses + wager + adjustment;
    }
    if (difference == 1 && !cannonball) {
      return (nbCards * pointsPerCard + bonuses) ~/ 2 - wager + adjustment;
    }
    return -wager + adjustment;
  }
}

SkullKingScoreCalculator getSkullKingScoreCalculator(SkullKingGameParameters parameters) => switch (parameters.rules) {
  SkullKingRules.initial => InitialSkullKingScoreCalculator(),
  SkullKingRules.since2021 =>
    parameters.rascalScore
        ? Since2021RascalSkullKingScoreCalculator(cannonballEnabled: parameters.rascalCannonball)
        : Since2021SkullKingScoreCalculator(),
};
