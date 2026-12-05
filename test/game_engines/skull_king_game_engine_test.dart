// shared_preferences is only used to give the preferences a store in the tests
// ignore_for_file: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:pref/pref.dart';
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
      expect(SkullKingGameEngine().createGame(skullKingPlayers).parameters.expansionPack2025, isFalse);
    });

    test('the expansion pack is taken from the settings with the rules since 2021', () async {
      await setPreferences({sk2025ExpansionPackPrefKey: true});
      expect(SkullKingGameEngine().createGame(skullKingPlayers).parameters.expansionPack2025, isTrue);
    });

    test('the expansion pack does not apply to the initial rules, even if its setting is still on', () async {
      await setPreferences({sk2025ExpansionPackPrefKey: true, skRulesPrefKey: SkullKingRules.initial.name});
      expect(SkullKingGameEngine().createGame(skullKingPlayers).parameters.expansionPack2025, isFalse);
    });
  });
}
