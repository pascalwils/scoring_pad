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
    final entries = <GameType>[];
    for (final key in box.keys) {
      final type = GameType.values.where((it) => it.id == key).firstOrNull;
      if (type == null) {
        // A game that does not exist anymore must not prevent from reading the others
        talker.warning("Unknown favorite game $key ignored.");
      } else {
        entries.add(type);
      }
    }
    return Favorites(entries: entries);
  }

  @override
  Future<void> toggle(GameType game) async {
    final box = Hive.box(favoriteBoxName);
    if (box.get(game.id) == null) {
      await box.put(game.id, 0);
      talker.debug("Add favorite '$game' to database.");
    } else {
      await box.delete(game.id);
      talker.debug("Remove favorite '$game' from database.");
    }
  }
}

void registerFavoritesRepository() {
  di.registerSingleton<FavoritesRepository>(FavoritesRepositoryImpl());
}
