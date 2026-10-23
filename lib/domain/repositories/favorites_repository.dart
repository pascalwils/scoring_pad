import 'package:talker/talker.dart';

import '../../data/models/favorites.dart';
import '../../data/models/game_type.dart';

final talker = Talker();

abstract class FavoritesRepository {
  Future<Favorites> getAll();
  Future<void> toggle(GameType game);
}
