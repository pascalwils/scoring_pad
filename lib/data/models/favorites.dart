import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_type.dart';

part 'favorites.freezed.dart';

@freezed
abstract class Favorites with _$Favorites {
  const Favorites._();
  const factory Favorites({required List<GameType> entries}) = _Favorites;

  factory Favorites.empty() {
    return const Favorites(entries: []);
  }

  GameType getFavorite(int i) => entries[i];

  bool isFavorite(GameType game) {
    return entries.contains(game);
  }

  bool get isEmpty => entries.isEmpty;

  int get length => entries.length;
}
