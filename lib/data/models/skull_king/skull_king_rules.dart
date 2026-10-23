import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import '../../../settings/pref_keys.dart';

enum SkullKingRules {
  initial,
  since2021;

  static SkullKingRules fromString(String name) {
    return SkullKingRules.values.firstWhere((e) => e.name == name, orElse: () => SkullKingRules.initial);
  }

  static SkullKingRules fromPreferences() {
    final pref = di.get<PrefServiceShared>();
    return fromString(pref.get(skRulesPrefKey));
  }
}
