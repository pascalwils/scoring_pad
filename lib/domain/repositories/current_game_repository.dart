import '../../data/models/game_state.dart';

abstract class CurrentGameRepository {
  Future<GameState?> get();
  Future<void> save(GameState state);
  Future<void> clear();
}
