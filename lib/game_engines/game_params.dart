import '../data/models/game_player.dart';

/// What a game engine needs to create a game.
///
/// By default, only the players. The games that have more to choose use a subclass, as [SkullKingGameParams].
class GameParams {
  final List<GamePlayer> players;

  const GameParams({required this.players});
}
