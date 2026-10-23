import 'package:hive_ce/hive.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../domain/repositories/favorites_repository.dart';
import '../sources/datasource.dart';
import '../models/favorites.dart';
import '../models/game_type.dart';

final talker = Talker();

class FavoritesRepositoryImpl extends FavoritesRepository {
  @override
  Future<Favorites> getAll() async {
    final box = Hive.box(favoriteBoxName);
    talker.debug("Get all favorites.");
    return Favorites(entries: box.keys.map((e) => GameType.fromId(e)).toList().whereType<GameType>().toList());
  }

  @override
  Future<void> toggle(GameType game) async {
    final box = Hive.box(favoriteBoxName);
    if (box.get(game.id) == null) {
      box.put(game.id, 0);
      talker.debug("Add favorite '$game' to database.");
    } else {
      box.delete(game.id);
      talker.debug("Remove favorite '$game' from database.");
    }
  }
}

void registerFavoritesRepository() {
  di.registerSingleton<FavoritesRepository>(FavoritesRepositoryImpl());
}
