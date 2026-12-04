import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_player_game.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_player_round.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';

const skullKingPlayers = [
  GamePlayer(name: "toto", colorIndex: 0),
  GamePlayer(name: "titi", colorIndex: 1),
  GamePlayer(name: "tata", colorIndex: 2),
];

SkullKingPlayerRound skullKingRound({
  int bids = 0,
  int won = 0,
  Map<SkullKingRoundField, int> others = const {},
  bool? cannonball,
}) => SkullKingPlayerRound(
  fields: {
    if (bids != 0) SkullKingRoundField.bids: bids,
    if (won != 0) SkullKingRoundField.won: won,
    ...others,
  },
  cannonball: cannonball,
);

/// A new Skull King game, with no score yet
SkullKingGame newSkullKingGame({
  List<GamePlayer> players = skullKingPlayers,
  SkullKingGameParameters parameters = const SkullKingGameParameters(),
  int startTimeMillis = 1000,
}) {
  final nbRounds = parameters.mode.nbCards.length;
  return SkullKingGame(
    players: players,
    currentRound: 0,
    finished: false,
    startTime: DateTime.fromMillisecondsSinceEpoch(startTimeMillis),
    parameters: parameters,
    playerGames: List.generate(
      players.length,
      (_) => SkullKingPlayerGame(rounds: List.filled(nbRounds, const SkullKingPlayerRound())),
    ),
  );
}

/// Replaces the round of a player
SkullKingGame withRound(SkullKingGame game, int playerIndex, int roundIndex, SkullKingPlayerRound round) {
  final playerGames = List<SkullKingPlayerGame>.from(game.playerGames);
  final rounds = List<SkullKingPlayerRound>.from(playerGames[playerIndex].rounds);
  rounds[roundIndex] = round;
  playerGames[playerIndex] = playerGames[playerIndex].copyWith(rounds: rounds);
  return game.copyWith(playerGames: playerGames);
}
