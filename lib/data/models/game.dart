import 'game_player.dart';
import 'game_type.dart';
import 'player.dart';

/// Defines the interface of all games
abstract class Game {
  /// Default constructor
  const Game();

  /// Returns the list of players of this game
  List<Player> getPlayers();

  /// Renames the players and returns a new game with renamed players
  Game renamePlayers(List<Player> newPlayers);

  /// Returns the start time of this game
  DateTime getStartTime();

  /// Returns true if this game is finished, false otherwise
  bool isFinished();

  /// Returns the type of this game
  GameType getGameType();

  /// Returns the key that uniquely identifies this game
  String getKey() {
    return getStartTime().millisecondsSinceEpoch.toString();
  }

  /// Compare this game to another by their start dates
  int compareTo(Game other) =>
      getStartTime().millisecondsSinceEpoch.compareTo(other.getStartTime().millisecondsSinceEpoch);

  /// Returns true if the given game is the same as this game, false otherwise
  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Game && runtimeType == other.runtimeType && compareTo(other) == 0;

  /// Returns a hashcode for this game
  @override
  int get hashCode => getStartTime().millisecondsSinceEpoch.hashCode;
}

/// Returns a list of renamed players
List<GamePlayer> renameGamePlayers(List<GamePlayer> players, List<Player> newPlayers) {
  assert(newPlayers.length == players.length);
  List<GamePlayer> newGamePlayers = List.empty(growable: true);
  for (int i = 0; i < newPlayers.length; i++) {
    newGamePlayers.add(GamePlayer(name: newPlayers[i].name, colorIndex: players[i].colorIndex));
  }
  return newGamePlayers;
}
