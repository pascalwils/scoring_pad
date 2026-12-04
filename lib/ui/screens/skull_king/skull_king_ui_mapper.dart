import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_player_game.dart';
import '../../../data/models/skull_king/skull_king_player_round.dart';
import '../../../data/models/skull_king/skull_king_round_field.dart';
import '../../../data/models/skull_king/skull_king_score_calculator.dart';
import '../../widgets/score_widget_state.dart';
import 'skull_king_player_round_state.dart';
import 'skull_king_round_data.dart';
import 'skull_king_round_ui_state.dart';

class SkullKingUiMapper {
  static SkullKingRoundUiState fromGame(SkullKingGame game) {
    return SkullKingRoundUiState(
      roundData: computeRoundData(game, game.currentRound),
      currentRound: game.currentRound,
      nbRounds: game.nbRounds(),
      isGameEnd: isLastRound(game),
      scoreState: computeScoreState(game),
    );
  }

  /// True if the current round is the last one of the game
  static bool isLastRound(SkullKingGame game) => game.currentRound + 1 >= game.nbRounds();

  /// Scores of the rounds before the current one, the best player first
  static ScoreWidgetState computeScoreState(SkullKingGame game) {
    final currentRound = game.currentRound;
    final calculator = getSkullKingScoreCalculator(game.parameters);
    final playerScores = List<PlayerScore>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      final scores = List<int>.empty(growable: true);
      scores.add(0);
      for (int j = 0; j < currentRound; j++) {
        scores.add(calculator.getScore(game: game, playerIndex: i, toRoundIndex: j));
      }
      playerScores.add(PlayerScore(player: game.players[i], scores: scores));
    }
    playerScores.sort((s1, s2) => s2.scores.last.compareTo(s1.scores.last));
    return ScoreWidgetState(scores: playerScores);
  }

  /// Writes the rounds of [data] into the game, for [roundIndex] (the current round by default).
  static SkullKingGame updateGameRound({
    required SkullKingGame game,
    required SkullKingRoundData data,
    int? roundIndex,
  }) {
    final index = roundIndex ?? game.currentRound;
    final copyPlayerGames = List<SkullKingPlayerGame>.from(game.playerGames);
    for (int i = 0; i < game.playerGames.length; i++) {
      final playerGame = game.playerGames[i];
      final copyRounds = List<SkullKingPlayerRound>.from(playerGame.rounds);
      copyRounds[index] = data.players[i].round;
      copyPlayerGames[i] = playerGame.copyWith(rounds: copyRounds);
    }
    return game.copyWith(playerGames: copyPlayerGames);
  }

  /// Starts the next round. The scores of the current round have already been written into the game.
  static SkullKingGame addNewRound(SkullKingGame game) {
    return game.copyWith(currentRound: game.currentRound + 1);
  }

  /// Returns true if nothing has been entered in the current round
  /// (a played round always has some tricks won, so every field is 0 only for a round not played yet).
  static bool isCurrentRoundEmpty(SkullKingGame game) {
    return game.playerGames.every(
      (playerGame) => playerGame.rounds[game.currentRound].fields.values.every((value) => value == 0),
    );
  }

  /// Computes the finished version of [game].
  ///
  /// Once finished, [SkullKingGame.currentRound] is the number of played rounds.
  /// Returns null if the game is not worth saving (nothing played yet).
  static SkullKingGame? finishGame(SkullKingGame game) {
    if (isCurrentRoundEmpty(game)) {
      // The current round has just been started but never played
      return game.currentRound == 0 ? null : game.copyWith(finished: true);
    }
    return game.copyWith(finished: true, currentRound: game.currentRound + 1);
  }

  static SkullKingRoundData updateScore(
    SkullKingRoundData roundData,
    int playerIndex,
    SkullKingRoundField field,
    int newValue,
  ) {
    final round = roundData.players[playerIndex].round;
    return _withPlayerRound(
      roundData,
      playerIndex,
      round.copyWith(fields: {...round.fields, field: newValue}),
    );
  }

  static SkullKingRoundData updateCannonBall(SkullKingRoundData roundData, int playerIndex, bool newValue) {
    final round = roundData.players[playerIndex].round;
    return _withPlayerRound(roundData, playerIndex, round.copyWith(cannonball: newValue));
  }

  /// Replaces the round of a player, and computes again the score of the round and the number of tricks won
  static SkullKingRoundData _withPlayerRound(SkullKingRoundData roundData, int playerIndex, SkullKingPlayerRound round) {
    final calculator = getSkullKingScoreCalculator(roundData.parameters);
    final players = List<SkullKingPlayerRoundState>.from(roundData.players);
    players[playerIndex] = players[playerIndex].copyWith(
      round: round,
      roundScore: calculator.getScoreForRound(round, roundData.nbCards),
    );
    return roundData.copyWith(players: players, nbWon: _getNbWon(players));
  }

  static int _getNbWon(List<SkullKingPlayerRoundState> players) {
    return players.fold(0, (total, it) => total + it.round.getValue(SkullKingRoundField.won));
  }

  /// Data of a round. With [keepInitialRound], the rounds are kept as the initial values of the edition.
  static SkullKingRoundData computeRoundData(SkullKingGame game, int roundIndex, {bool keepInitialRound = false}) {
    return SkullKingRoundData(
      nbCards: game.nbCards(roundIndex: roundIndex),
      nbWon: game.nbWon(roundIndex),
      nbRounds: game.nbRounds(),
      players: _getPlayers(game, roundIndex, keepInitialRound),
      parameters: game.parameters,
    );
  }

  static List<SkullKingPlayerRoundState> _getPlayers(SkullKingGame game, int roundIndex, bool keepInitialRound) {
    var result = List<SkullKingPlayerRoundState>.empty(growable: true);
    final calculator = getSkullKingScoreCalculator(game.parameters);
    final nbCards = game.nbCards(roundIndex: roundIndex);
    for (var i = 0; i < game.players.length; i++) {
      final player = game.players[i];
      final round = game.playerGames[i].rounds[roundIndex];
      result.add(
        SkullKingPlayerRoundState(
          name: player.name,
          colorIndex: player.colorIndex,
          totalScore: calculator.getScore(game: game, playerIndex: i, toRoundIndex: roundIndex - 1),
          roundScore: calculator.getScoreForRound(round, nbCards),
          nbCards: nbCards,
          round: round,
          initialRound: keepInitialRound ? round : null,
        ),
      );
    }
    return result;
  }
}
