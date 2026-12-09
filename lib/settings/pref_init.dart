import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import '../data/models/skull_king/skull_king_game_mode.dart';
import '../data/models/skull_king/skull_king_rules.dart';
import 'graph_curve_shape.dart';
import 'pref_keys.dart';
import 'pref_locale.dart';
import 'pref_theme.dart';

Future<PrefServiceShared> prefServiceInit() async {
  return PrefServiceShared.init(
    defaults: {
      // application
      uiThemePrefKey: PrefTheme.dark.name,
      uiColorPrefKey: Colors.blue.toARGB32(),
      graphCurveShapePrefKey: GraphCurveShape.curved.name,
      localePrefKey: PrefLocale.fromCurrentLocale().getId(),
      errorReportAcknowledgedPrefKey: '',
      // skullking
      skModePrefKey: SkullKingGameMode.regular.name,
      skRulesPrefKey: SkullKingRules.initial.name,
      skLootCardsPrefKey: false,
      skAdvancedPiratesPrefKey: false,
      skFreeAdjustmentPrefKey: false,
      skEmojiForBonusTypesPrefKey: false,
      skRascalScoreModePrefKey: false,
      skRascalCannonballPrefKey: false,
      sk2025ExpansionPackPrefKey: false,
      // free game
      fgHighScoreWin: true,
      fgRoundScoreDefined: false,
      fgRoundScore: 0,
      fgAllowNegativeScore: false,
      fgEndScoreDefined: false,
      fgEndScore: 0,
    },
  );
}
