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
  void continueGame() {
    // final currentGame = ref.read(currentGameManager).game as SkullKingGame;
    // if (currentGame.currentRound < currentGame.nbRounds()) {
    //   context.go('/${SkullKingRoundScreen.path}');
    // } else {
    //   endGame();
    // }
  }

  @override
  Bounds<int> getPlayerNumberBounds() =>
      Bounds(min: SkullKingGame.nbMinPlayers, max: SkullKingGame.getNbMaxPlayers(SkullKingRules.fromPreferences()));

  @override
  void endGame() {
    // final game = ref.read(currentGameManager).game as SkullKingGame;
    // ref.read(gamesManager.notifier).saveGame(game.copyWith(finished: true));
    // context.go('/${SkullKingEndScreen.path}');
  }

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
      final scores = getTotalScores(game);
      final playerIndex = skGame.players.indexWhere((it) => it.name == player.name);
      final playerScore = scores[playerIndex];
      final maxScore = scores.reduce(max);
      if (scores.indexOf(maxScore) == playerIndex || playerScore >= maxScore) {
        return true;
      }
    }
    return false;
  }

  @override
  String? getRulesFilename() {
    final pref = di.get<PrefServiceShared>();
    return "skull_king-${pref.get(skRulesPrefKey)}";
  }

  SkullKingGame _createGame(List<GamePlayer> players) {
    final pref = di.get<PrefServiceShared>();
    final parameters = SkullKingGameParameters(
      mode: SkullKingGameMode.fromPreferences(),
      rules: SkullKingRules.fromPreferences(),
      lootCardsPresent: pref.get(skLootCardsPrefKey),
      advancedPirateAbilitiesEnabled: pref.get(skAdvancedPiratesPrefKey),
      additionalBonusesEnabled: pref.get(skAdditionalBonusesPrefKey),
      rascalScore: pref.get(skRascalScoreMode),
      rascalCannonball: pref.get(skRascalCannonball),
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
