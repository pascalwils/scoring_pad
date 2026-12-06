import 'dart:collection';

import '../data/game_category.dart';
import '../data/models/game.dart';
import '../data/models/game_type.dart';
import 'free_game_engine.dart';
import 'hilo_game_engine.dart';
import 'papayoo_game_engine.dart';
import 'take5_game_engine.dart';
import 'game_engine.dart';
import 'skull_king_game_engine.dart';

class GameCatalog {
  static final GameCatalog _singleton = GameCatalog._internal();

  final Map<GameCategory, List<GameType>> _entries = HashMap();
  final Map<GameType, GameEngine<Game>> _engines = HashMap();

  factory GameCatalog() {
    return _singleton;
  }

  GameCatalog._internal() {
    //_entries.putIfAbsent(GameCategory.dice, () => List<GameType>.empty());
    _entries.putIfAbsent(GameCategory.card, () => _createCardGames());
    //_entries.putIfAbsent(GameCategory.board, () => _createBoardGames());

    _engines.putIfAbsent(GameType.papayoo, () => PapayooGameEngine());
    _engines.putIfAbsent(GameType.skullking, () => SkullKingGameEngine());
    _engines.putIfAbsent(GameType.take5, () => Take5GameEngine());
    _engines.putIfAbsent(GameType.hilo, () => HiloGameEngine());
    _engines.putIfAbsent(GameType.free, () => FreeGameEngine());
  }

  List<GameType> getGamesWithCategory(GameCategory category) => _entries[category] ?? const [];

  GameEngine<Game>? getGameEngine(GameType type) => _engines[type];

  List<GameType> _createCardGames() {
    return [
      GameType.papayoo,
      // GameType.prophecy,
      GameType.skullking,
      GameType.take5,
      GameType.hilo,
    ];
  }
}
