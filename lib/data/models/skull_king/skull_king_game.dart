import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../common/constants.dart';
import 'skull_king_game_mode.dart';
import 'skull_king_game_parameters.dart';
import 'skull_king_round_field.dart';
import 'skull_king_rules.dart';
import 'skull_king_player_game.dart';

import '../game.dart';
import '../game_player.dart';
import '../game_type.dart';
import '../player.dart';

part 'skull_king_game.freezed.dart';

@freezed
abstract class SkullKingGame extends Game with _$SkullKingGame {
  static const nbMinPlayers = 2;
  static const nbMaxPlayersOldRules = 6;

  static const nbPirates = 6;
  static const nbPiratesWithExpansion = nbPirates + 1; // Mary Thorne, of the 2025 expansion pack
  static const nbMermaids = 2;
  static const nbLoots = 2;
  static const nbColors = 3;
  static const nbSeaMonsters = 3;

  const SkullKingGame._();

  /// Number of pirates (the Tigress included) that can be captured in a round
  static int getNbPirates(SkullKingGameParameters parameters) =>
      parameters.expansionPack2025 ? nbPiratesWithExpansion : nbPirates;

  const factory SkullKingGame({
    required List<GamePlayer> players,
    required int currentRound,
    required bool finished,
    required DateTime startTime,
    required SkullKingGameParameters parameters,
    required List<SkullKingPlayerGame> playerGames,
  }) = _SkullKingGame;

  /// Number of players from which the number of cards dealt can be limited (the deck is not big enough)
  static const nbPlayersWithAllCards = 6;

  /// True if the number of cards dealt to each player can be chosen: with the rules since 2021, as soon as there are
  /// more than six players, except for the mode with five cards in every round
  static bool canChooseMaxNbCards({
    required SkullKingRules rules,
    required SkullKingGameMode mode,
    required int nbPlayers,
  }) => rules == SkullKingRules.since2021 && mode != SkullKingGameMode.swiftNSalty && nbPlayers > nbPlayersWithAllCards;

  /// The number of cards that is proposed when it can be chosen: nine with eight players or more
  static int getDefaultMaxNbCards(int nbPlayers) => nbPlayers > nbMaxPlayersOldRules + 1
      ? SkullKingGameParameters.nbMaxCards - 1
      : SkullKingGameParameters.nbMaxCards;

  static int getNbMaxPlayers(SkullKingRules rules) => switch (rules) {
    SkullKingRules.initial => nbMaxPlayersOldRules,
    _ => nbMaxPlayers,
  };

  int nbCards({int? roundIndex}) {
    int result = parameters.mode.nbCards[roundIndex ?? currentRound];
    return min(result, parameters.maxNbCards);
  }

  int nbRounds() {
    return playerGames[0].rounds.length;
  }

  int nbWon(int roundIndex) {
    if (roundIndex < 0 || roundIndex >= playerGames[0].rounds.length) {
      return 0;
    }
    int result = 0;
    for (var game in playerGames) {
      result += game.rounds[roundIndex].getValue(SkullKingRoundField.won);
    }
    return result;
  }

  @override
  List<Player> getPlayers() => players.map((e) => Player(name: e.name)).toList();

  @override
  DateTime getStartTime() => startTime;

  @override
  bool isFinished() => finished;

  @override
  GameType getGameType() => GameType.skullking;

  @override
  Game renamePlayers(List<Player> newPlayers) {
    return copyWith(players: renameGamePlayers(players, newPlayers));
  }
}
