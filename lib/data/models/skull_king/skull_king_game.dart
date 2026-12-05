import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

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
  static const nbMaxPlayers = 8;
  static const nbMaxPlayersOldRules = 6;
  static const nbMaxCardsFor8Players = 9;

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

  static int getNbMaxPlayers(SkullKingRules rules) => switch (rules) {
    SkullKingRules.initial => nbMaxPlayersOldRules,
    _ => nbMaxPlayers,
  };

  int nbCards({int? roundIndex}) {
    int result = parameters.mode.nbCards[roundIndex ?? currentRound];
    if (players.length == nbMaxPlayers) {
      result = min(result, nbMaxCardsFor8Players);
    }
    return result;
  }

  int nbRounds() {
    return playerGames[0].rounds.length;
  }

  int nbWon(int roundIndex) {
    if(roundIndex < 0 || roundIndex >= playerGames[0].rounds.length) {
      return 0;
    }
    int result = 0;
    for(var game in playerGames) {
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
