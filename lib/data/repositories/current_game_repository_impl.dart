import 'package:hive_ce/hive.dart';
import 'package:watch_it/watch_it.dart';

import '../../common/logger.dart';
import '../../domain/repositories/current_game_repository.dart';
import '../sources/datasource.dart';
import '../models/game_state.dart';

class CurrentGameRepositoryImpl extends CurrentGameRepository {
  static const key = "gameKey";

  @override
  Future<GameState?> get() async {
    talker.debug("Get current game.");
    final box = Hive.box(currentGameBoxName);
    return box.get(key, defaultValue: null);
  }

  @override
  Future<void> save(GameState state) async {
    final box = Hive.box(currentGameBoxName);
    await box.put(key, state);
    talker.debug("Current game has been saved.");
  }

  @override
  Future<void> clear() async {
    final box = Hive.box(currentGameBoxName);
    await box.clear();
  }
}

void registerCurrentGameRepository() {
  di.registerSingleton<CurrentGameRepository>(CurrentGameRepositoryImpl());
}
