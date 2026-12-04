import 'dart:core';
import 'dart:math';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/standard/standard_game_parameters.dart';
import '../../../l10n/app_localizations.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../managers/current_game_manager.dart';
import '../../widgets/score_widget_state.dart';
import 'standard_game_player_round_state.dart';
import 'standard_game_player_tile.dart';
import 'standard_game_round_data.dart';
import 'standard_game_round_edit_screen.dart';
import 'standard_game_round_screen.dart';
import 'standard_game_round_ui_mapper.dart';

class StandardGameUiTools {
  // Prevent construction of this utility class
  StandardGameUiTools._();

  static Column buildRoundListView(
    BuildContext context,
    int currentRound,
    StandardGameRoundData roundData,
    Function(int, int) callback,
    Widget? button,
  ) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final textStyle = TextStyle(
      color: Theme.of(context).colorScheme.onPrimaryContainer,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 16),
              Text(tr.roundNumber(currentRound + 1), style: textStyle),
              Text(tr.roundTotal(roundData.total), style: textStyle),
              (button ?? const SizedBox(width: 16)),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: roundData.players.length,
            itemBuilder: (BuildContext context, int itemIndex) {
              return StandardGamePlayerTile(
                state: roundData.players[itemIndex],
                callback: (newScore) => callback(itemIndex, newScore),
                remainder: roundData.remainder,
              );
            },
          ),
        ),
      ],
    );
  }

  static Widget buildEditRoundButton(BuildContext context, int currentRound, AppLocalizations tr) {
    if (currentRound > 0) {
      final items = List<int>.generate(currentRound, (index) => index);
      return DropdownButtonHideUnderline(
        child: DropdownButton2<int>(
          customButton: Icon(Icons.undo, color: Theme.of(context).colorScheme.onPrimaryContainer),
          items: [
            ...items.map(
              (e) => DropdownItem<int>(
                value: e,
                child: Text(
                  tr.roundNumber(e + 1),
                  style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer),
                ),
              ),
            ),
          ],
          onChanged: (value) async {
            if (value != null) {
              final result = await context.push<StandardGameRoundData>(
                '/${StandardGameRoundScreen.path}/${StandardGameRoundEditScreen.path}/$value',
              );
              // null means the edition has been cancelled
              if (result != null) {
                await _applyRoundEdition(value, result);
              }
            }
          },
          dropdownStyleData: const DropdownStyleData(width: 100, padding: EdgeInsets.symmetric(vertical: 6)),
        ),
      );
    } else {
      return const SizedBox(width: 12);
    }
  }

  static Future<void> _applyRoundEdition(int roundIndex, StandardGameRoundData roundData) async {
    final manager = di<CurrentGameManager>();
    final game = manager.currentGame.value?.game;
    if (game is StandardGame) {
      await manager.saveCurrentGame(StandardGameUiMapper.updateGameRound(game, roundData, roundIndex: roundIndex));
    }
  }

  static StandardGameRoundData computeRoundData(StandardGame game, int round) {
    final total = game.rounds.map((playerRounds) => playerRounds[round]).fold(0, (a, b) => a + b);
    final remainder = game.parameters.roundScoreDefined ? game.parameters.roundScore - total : null;
    final players = _computePlayersFromGame(game, round);
    return StandardGameRoundData(players: players, total: total, remainder: remainder);
  }

  static List<StandardGamePlayerRoundState> _computePlayersFromGame(StandardGame game, int round) {
    final players = List<StandardGamePlayerRoundState>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      final rounds = game.rounds[i];
      players.add(
        StandardGamePlayerRoundState(
          name: game.players[i].name,
          colorIndex: game.players[i].colorIndex,
          totalScore: rounds.take(round).fold(0, (a, b) => a + b),
          roundScore: rounds[round],
        ),
      );
    }
    return players;
  }

  static bool computeGameEnd(StandardGameParameters parameters, List<StandardGamePlayerRoundState> players) {
    if (parameters.endScoreDefined && players.isNotEmpty) {
      final maxScore = players.map((it) => it.totalScore + it.roundScore).reduce(max);
      return maxScore >= parameters.endScore;
    }
    return false;
  }

  static ScoreWidgetState computeScoresFromGame(StandardGame game) {
    final currentRound = game.currentRound;
    final playerScores = List<PlayerScore>.empty(growable: true);
    for (int i = 0; i < game.players.length; i++) {
      final scores = List<int>.empty(growable: true);
      final playerRounds = game.rounds[i];
      int total = 0;
      scores.add(0);
      for (int j = 0; j < currentRound; j++) {
        total += playerRounds[j];
        scores.add(total);
      }
      playerScores.add(PlayerScore(player: game.players[i], scores: scores));
    }
    if (game.parameters.highScoreWins) {
      playerScores.sort((s1, s2) => s2.scores.last.compareTo(s1.scores.last));
    } else {
      playerScores.sort((s1, s2) => s1.scores.last.compareTo(s2.scores.last));
    }
    return ScoreWidgetState(scores: playerScores);
  }

  static bool computeCanEndCurrentRound(StandardGameParameters parameters, int roundTotal) {
    return !parameters.roundScoreDefined || (roundTotal == parameters.roundScore);
  }

  static StandardGameRoundData updateScore(
    StandardGameParameters parameters,
    StandardGameRoundData roundData,
    int playerIndex,
    int newScore,
  ) {
    final players = List<StandardGamePlayerRoundState>.from(roundData.players);
    final clampedScore = parameters.authorizedNegativeScore ? newScore : max(0, newScore);
    players[playerIndex] = players[playerIndex].copyWith(roundScore: clampedScore);
    final roundTotal = players.map((it) => it.roundScore).fold(0, (a, b) => a + b);
    final remainder = parameters.roundScoreDefined ? parameters.roundScore - roundTotal : null;
    return StandardGameRoundData(players: players, total: roundTotal, remainder: remainder);
  }
}
