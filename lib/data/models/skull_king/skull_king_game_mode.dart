import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import '../../../settings/pref_keys.dart';

enum SkullKingGameMode {
  regular([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]),
  evenKeeled([2, 2, 4, 4, 6, 6, 8, 8, 10, 10]),
  skipToTheBrawl([6, 7, 8, 9, 10]),
  swiftNSalty([5, 5, 5, 5, 5]),
  broadsideBarrage([10, 10, 10, 10, 10, 10, 10, 10, 10, 10]),
  whirlpool([9, 9, 7, 7, 5, 5, 3, 3, 1, 1]);

  final List<int> nbCards;

  const SkullKingGameMode(this.nbCards);

  static SkullKingGameMode fromString(String name) {
    return SkullKingGameMode.values.firstWhere((e) => e.name == name, orElse: () => SkullKingGameMode.regular);
  }

  static SkullKingGameMode fromPreferences() {
    final pref = di.get<PrefServiceShared>();
    return fromString(pref.get(skModePrefKey));
  }
}
