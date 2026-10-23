import 'package:hive_ce_flutter/adapters.dart';

import 'hive_registrar.g.dart';

const String favoriteBoxName = "favorites";
const String playerBoxName = "players";
const String currentGameBoxName = "currentGame";
const String gamesBoxName = "games";

Future<void> initDatasource() async {
  await Hive.initFlutter();

  Hive.registerAdapters();

  await Hive.openBox(favoriteBoxName);
  await Hive.openBox(playerBoxName);
  await Hive.openBox(currentGameBoxName);
  await Hive.openBox(gamesBoxName);
}
