import 'dart:math';

import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import 'game_engine.dart';
import '../data/models/game.dart';
import '../data/models/player.dart';
import '../data/models/skull_king/skull_king_score_calculator.dart';
import '../data/models/game_player.dart';
import '../data/models/skull_king/skull_king_game.dart';
import '../data/models/skull_king/skull_king_game_mode.dart';
import '../data/models/skull_king/skull_king_player_game.dart';
import '../data/models/skull_king/skull_king_player_round.dart';
import '../data/models/skull_king/skull_king_rules.dart';
import '../data/models/skull_king/skull_king_game_parameters.dart';
import '../common/bounds.dart';
import '../settings/pref_keys.dart';

class SkullKingGameEngine extends GameEngine {
  @override
  Game createGame(List<GamePlayer> players) {
    return _createGame(players);
  }

  @override
  Bounds<int> getPlayerNumberBounds() =>
      Bounds(min: SkullKingGame.nbMinPlayers, max: SkullKingGame.getNbMaxPlayers(SkullKingRules.fromPreferences()));

  @override
  List<int> getTotalScores(Game game) {
    final skGame = game as SkullKingGame;
    final scores = List<int>.empty(growable: true);
    final calculator = getSkullKingScoreCalculator(skGame.parameters);
    for (int i = 0; i < skGame.players.length; i++) {
      scores.add(calculator.getScore(game: skGame, playerIndex: i, toRoundIndex: skGame.currentRound - 1));
    }
    return scores;
  }

  @override
  bool isWinner(Game game, Player player) {
    final skGame = game as SkullKingGame;
    if (skGame.isFinished()) {
      final playerIndex = skGame.players.indexWhere((it) => it.name == player.name);
      if (playerIndex < 0) {
        return false;
      }
      final scores = getTotalScores(game);
      return scores[playerIndex] >= scores.reduce(max);
    }
    return false;
  }

  @override
  String? getRulesFilename() => getRulesFilenameFor(SkullKingRules.fromPreferences());

  /// Name of the file of the rules of a game
  static String getRulesFilenameFor(SkullKingRules rules) => "skull_king-${rules.name}";

  SkullKingGame _createGame(List<GamePlayer> players) {
    final pref = di.get<PrefServiceShared>();
    final rules = SkullKingRules.fromPreferences();
    // The options of the settings are hidden with the initial rules, but their values are still stored:
    // they must not apply to a game with the initial rules.
    final since2021 = rules == SkullKingRules.since2021;
    final rascalScore = since2021 && pref.get(skRascalScoreMode);
    final parameters = SkullKingGameParameters(
      mode: SkullKingGameMode.fromPreferences(),
      rules: rules,
      lootCardsPresent: since2021 && pref.get(skLootCardsPrefKey),
      advancedPirateAbilitiesEnabled: since2021 && pref.get(skAdvancedPiratesPrefKey),
      additionalBonusesEnabled: since2021 && pref.get(skAdditionalBonusesPrefKey),
      rascalScore: rascalScore,
      rascalCannonball: rascalScore && pref.get(skRascalCannonball),
    );
    int nbRounds = parameters.mode.nbCards.length;
    final rounds = List<SkullKingPlayerGame>.generate(
      players.length,
      (_) => SkullKingPlayerGame(rounds: List.filled(nbRounds, const SkullKingPlayerRound())),
    );
    return SkullKingGame(
      players: players,
      parameters: parameters,
      currentRound: 0,
      finished: false,
      startTime: DateTime.now(),
      playerGames: rounds,
    );
  }
}
