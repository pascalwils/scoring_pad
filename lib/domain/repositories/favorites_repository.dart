
import '../../data/models/favorites.dart';
import '../../data/models/game_type.dart';

abstract class FavoritesRepository {
  Future<Favorites> getAll();
  Future<void> toggle(GameType game);
}
