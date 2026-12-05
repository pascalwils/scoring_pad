import '../l10n/app_localizations.dart';
import 'widgets/score_widget_state.dart';

/// Names of the winners: the players that have the best score, so several players when they are tied.
///
/// [state] must list the players from the best to the worst, as the scoreboards do.
List<String> getWinnerNames(ScoreWidgetState state) {
  if (state.scores.isEmpty) {
    return const [];
  }
  final bestScore = state.scores.first.scores.last;
  return [
    for (final playerScore in state.scores)
      if (playerScore.scores.last == bestScore) playerScore.player.name,
  ];
}

/// Maximum number of names written in a message
const maxDisplayedNames = 3;

/// Writes names as a list in the language of the application: "A", "A and B", "A, B and C".
/// Beyond [maxDisplayedNames] names, only the first ones are written, followed by ", ...": "A, B, C, ..."
String joinNames(List<String> names, AppLocalizations tr) {
  if (names.length < 2) {
    return names.join();
  }
  if (names.length > maxDisplayedNames) {
    return '${names.take(maxDisplayedNames).join(', ')}, ...';
  }
  return '${names.sublist(0, names.length - 1).join(', ')} ${tr.namesAnd} ${names.last}';
}

/// Message of the end of a game: one winner, or the players that are tied for the win
String getWinnersMessage(
  List<String> winners,
  AppLocalizations tr, {
  required String Function(String name) winner,
  required String Function(String names) tied,
}) {
  return switch (winners.length) {
    0 => '',
    1 => winner(winners.first),
    _ => tied(joinNames(winners, tr)),
  };
}
