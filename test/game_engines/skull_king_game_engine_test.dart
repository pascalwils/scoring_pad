// shared_preferences is only used to give the preferences a store in the tests
// ignore_for_file: depend_on_referenced_packages
import 'package:scoring_pad/game_engines/game_params.dart';
import 'package:scoring_pad/game_engines/skull_king_game_params.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_mode.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/game_engines/skull_king_game_engine.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:watch_it/watch_it.dart';

import '../helpers/skull_king_games.dart';

void main() {
  Future<void> setPreferences(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues({});
    await di.reset();
    final defaults = <String, Object>{
      skModePrefKey: 'regular',
      skRulesPrefKey: SkullKingRules.since2021.name,
      skLootCardsPrefKey: false,
      skAdvancedPiratesPrefKey: false,
      skFreeAdjustmentPrefKey: false,
      skRascalScoreModePrefKey: false,
      skRascalCannonballPrefKey: false,
      sk2025ExpansionPackPrefKey: false,
      ...values,
    };
    di.registerSingleton<PrefServiceShared>(await PrefServiceShared.init(defaults: defaults));
  }

  tearDown(() => di.reset());

  group('options of a new game', () {
    test('the expansion pack is off by default', () async {
      await setPreferences({});
      expect(
        SkullKingGameEngine().createGame(const GameParams(players: skullKingPlayers)).parameters.expansionPack2025,
        isFalse,
      );
    });

    test('the expansion pack is taken from the settings with the rules since 2021', () async {
      await setPreferences({sk2025ExpansionPackPrefKey: true});
      expect(
        SkullKingGameEngine().createGame(const GameParams(players: skullKingPlayers)).parameters.expansionPack2025,
        isTrue,
      );
    });

    test('the expansion pack does not apply to the initial rules, even if its setting is still on', () async {
      await setPreferences({sk2025ExpansionPackPrefKey: true, skRulesPrefKey: SkullKingRules.initial.name});
      expect(
        SkullKingGameEngine().createGame(const GameParams(players: skullKingPlayers)).parameters.expansionPack2025,
        isFalse,
      );
    });
  });
  group('maximum number of cards of a new game', () {
    List<GamePlayer> players(int nb) => [for (int i = 0; i < nb; i++) GamePlayer(name: 'p$i', colorIndex: i)];
    int maxNbCards(int nbPlayers, {int? chosen}) => SkullKingGameEngine()
        .createGame(SkullKingGameParams(players: players(nbPlayers), maxNbCards: chosen))
        .parameters
        .maxNbCards;

    test('is chosen with more than six players', () async {
      await setPreferences({});
      expect(maxNbCards(7, chosen: 6), 6);
      expect(maxNbCards(8, chosen: 8), 8);
    });

    test('is proposed when it has not been chosen', () async {
      await setPreferences({});
      expect(maxNbCards(7), 10);
      expect(maxNbCards(8), 9);
    });

    test('is kept in the limits of the cards', () async {
      await setPreferences({});
      expect(maxNbCards(8, chosen: 0), 1);
      expect(maxNbCards(8, chosen: 25), 10);
    });

    test('is proposed when only the players are given', () async {
      await setPreferences({});
      final game = SkullKingGameEngine().createGame(GameParams(players: players(8)));
      expect(game.parameters.maxNbCards, 9);
    });

    test('is not limited with six players or less, even if a number is given', () async {
      await setPreferences({});
      expect(maxNbCards(6, chosen: 3), 10);
    });

    test('is not limited with the rules before 2021', () async {
      await setPreferences({skRulesPrefKey: SkullKingRules.initial.name});
      expect(maxNbCards(7, chosen: 3), 10);
    });

    test('is not limited in the mode with five cards in every round', () async {
      await setPreferences({skModePrefKey: SkullKingGameMode.swiftNSalty.name});
      expect(maxNbCards(8, chosen: 3), 10);
    });
  });
}
