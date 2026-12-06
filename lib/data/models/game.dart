import 'game_player.dart';
import 'game_type.dart';
import 'player.dart';

/// Defines the interface of all games
abstract class Game {
  /// Default constructor
  const Game();

  /// The players of this game, without their colors
  List<Player> get participants;

  /// Renames the players and returns a new game with renamed players
  Game renamePlayers(List<Player> newPlayers);

  /// The start time of this game
  DateTime get startTime;

  /// True if this game is finished, false otherwise
  bool get finished;

  /// The type of this game
  GameType get gameType;

  /// The key that uniquely identifies this game
  String get key => startTime.millisecondsSinceEpoch.toString();

  /// Compare this game to another by their start dates
  int compareTo(Game other) => startTime.millisecondsSinceEpoch.compareTo(other.startTime.millisecondsSinceEpoch);

  /// Returns true if the given game is the same as this game, false otherwise
  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Game && runtimeType == other.runtimeType && compareTo(other) == 0;

  /// Returns a hashcode for this game
  @override
  int get hashCode => startTime.millisecondsSinceEpoch.hashCode;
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
