import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:scoring_pad/data/models/favorites.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/domain/repositories/favorites_repository.dart';
import 'package:scoring_pad/ui/managers/favorite_manager.dart';

import '../../helpers/fakes.dart';
import 'favorite_manager_test.mocks.dart';

@GenerateMocks([], customMocks: [MockSpec<FavoritesRepository>(as: #MockFavoritesRepository)])
void main() {
  test('load all favorites', () async {
    final repository = MockFavoritesRepository();
    when(repository.getAll()).thenAnswer((_) async => Favorites(entries: [GameType.skullking]));
    final manager = FavoriteManager(repository);
    final result = await manager.loadFavorites.runAsync();
    expect(result.entries, hasLength(1));
    expect(result.getFavorite(0), GameType.skullking);
    expect(manager.favorites.value.getFavorite(0), GameType.skullking);
  });

  test('toggle on a favorite', () async {
    final repository = FakeFavoritesRepository();
    final manager = FavoriteManager(repository);
    await manager.toggleFavorite.runAsync(GameType.hilo);
    expect(manager.favorites.value.entries, hasLength(1));
    expect(manager.favorites.value.getFavorite(0), GameType.hilo);
  });

  test('toggle off a favorite', () async {
    final repository = FakeFavoritesRepository();
    await repository.toggle(GameType.skullking);
    final manager = FavoriteManager(repository);
    await manager.toggleFavorite.runAsync(GameType.skullking);
    expect(manager.favorites.value.entries, hasLength(0));
  });

  test('the favorites are read again once the change is written', () async {
    final repository = _SlowFavoritesRepository();
    final manager = FavoriteManager(repository);

    await manager.toggleFavorite.runAsync(GameType.hilo);

    expect(manager.favorites.value.entries, [GameType.hilo]);
  });
}

/// Writes its change after a delay, like a real storage can
class _SlowFavoritesRepository extends FakeFavoritesRepository {
  @override
  Future<void> toggle(GameType game) async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await super.toggle(game);
  }
}
