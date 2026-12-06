import 'dart:math';

import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import 'game_engine.dart';
import 'game_params.dart';
import 'skull_king_game_params.dart';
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

class SkullKingGameEngine extends GameEngine<SkullKingGame> {
  @override
  SkullKingGame createGame(GameParams params) {
    return _createGame(params.players, params is SkullKingGameParams ? params.maxNbCards : null);
  }

  @override
  Bounds<int> getPlayerNumberBounds() =>
      Bounds(min: SkullKingGame.nbMinPlayers, max: SkullKingGame.getNbMaxPlayers(SkullKingRules.fromPreferences()));

  @override
  List<int> getTotalScores(SkullKingGame game) {
    final scores = List<int>.empty(growable: true);
    final calculator = getSkullKingScoreCalculator(game.parameters);
    for (int i = 0; i < game.players.length; i++) {
      scores.add(calculator.getScore(game: game, playerIndex: i, toRoundIndex: game.currentRound - 1));
    }
    return scores;
  }

  @override
  bool isWinner(SkullKingGame game, Player player) {
    if (game.isFinished()) {
      final playerIndex = game.players.indexWhere((it) => it.name == player.name);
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

  SkullKingGame _createGame(List<GamePlayer> players, int? maxNbCards) {
    final pref = di.get<PrefServiceShared>();
    final rules = SkullKingRules.fromPreferences();
    // The options of the settings are hidden with the initial rules, but their values are still stored:
    // they must not apply to a game with the initial rules.
    final since2021 = rules == SkullKingRules.since2021;
    final rascalScore = since2021 && pref.get(skRascalScoreModePrefKey);
    final mode = SkullKingGameMode.fromPreferences();
    // The number of cards is only limited when it can be chosen, whatever the value that is given
    final cardsCanBeLimited = SkullKingGame.canChooseMaxNbCards(rules: rules, mode: mode, nbPlayers: players.length);
    final parameters = SkullKingGameParameters(
      mode: mode,
      rules: rules,
      lootCardsPresent: since2021 && pref.get(skLootCardsPrefKey),
      advancedPirateAbilitiesEnabled: since2021 && pref.get(skAdvancedPiratesPrefKey),
      freeAdjustmentEnabled: since2021 && pref.get(skFreeAdjustmentPrefKey),
      rascalScore: rascalScore,
      rascalCannonball: rascalScore && pref.get(skRascalCannonballPrefKey),
      expansionPack2025: since2021 && pref.get(sk2025ExpansionPackPrefKey),
      maxNbCards: cardsCanBeLimited
          ? (maxNbCards ?? SkullKingGame.getDefaultMaxNbCards(players.length)).clamp(
              1,
              SkullKingGameParameters.nbMaxCards,
            )
          : SkullKingGameParameters.nbMaxCards,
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
