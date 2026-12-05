import 'package:command_it/command_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/favorites.dart';
import '../../../data/models/game_type.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoriteManager {
  final FavoritesRepository _repository;

  final ValueNotifier<Favorites> favorites = ValueNotifier(Favorites.empty());

  late final Command<void, Favorites> loadFavorites;
  late final Command<GameType, void> toggleFavorite;

  FavoriteManager(this._repository) {
    loadFavorites = Command.createAsyncNoParam<Favorites>(() async {
      final result = await _repository.getAll();
      favorites.value = result;
      return result;
    }, initialValue: Favorites.empty());

    toggleFavorite = Command.createAsyncNoResult<GameType>((gameType) async {
      // Read the favorites again only once the change is written
      await _repository.toggle(gameType);
      favorites.value = await _repository.getAll();
    });
  }

  void dispose() {
    loadFavorites.dispose();
    toggleFavorite.dispose();
  }
}

void registerFavoriteManager({required FavoritesRepository repository}) {
  di.registerSingleton<FavoriteManager>(FavoriteManager(repository), dispose: (m) => m.dispose());
}
