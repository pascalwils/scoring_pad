import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/l10n/app_localizations_fr.dart';
import 'package:scoring_pad/ui/widgets/score_widget_state.dart';
import 'package:scoring_pad/ui/winners.dart';

ScoreWidgetState _scores(Map<String, int> totals) => ScoreWidgetState(
  scores: [
    for (final entry in totals.entries)
      PlayerScore(
        player: GamePlayer(name: entry.key, colorIndex: 0),
        scores: [0, entry.value],
      ),
  ],
);

void main() {
  final en = AppLocalizationsEn();
  final fr = AppLocalizationsFr();

  group('winners', () {
    test('nobody wins an empty scoreboard', () {
      expect(getWinnerNames(ScoreWidgetState(scores: [])), isEmpty);
    });

    test('a single best score gives a single winner', () {
      expect(getWinnerNames(_scores({'toto': 50, 'titi': 40, 'tata': 10})), ['toto']);
    });

    test('the players that share the best score are all winners', () {
      expect(getWinnerNames(_scores({'toto': 50, 'titi': 50, 'tata': 10})), ['toto', 'titi']);
    });

    test('everybody wins when everybody is tied', () {
      expect(getWinnerNames(_scores({'toto': 0, 'titi': 0, 'tata': 0})), ['toto', 'titi', 'tata']);
    });

    test('a tie for another place than the first is not a tie for the win', () {
      expect(getWinnerNames(_scores({'toto': 50, 'titi': 40, 'tata': 40})), ['toto']);
    });

    test('works with negative scores', () {
      expect(getWinnerNames(_scores({'toto': -10, 'titi': -10, 'tata': -30})), ['toto', 'titi']);
    });
  });

  group('names', () {
    test('in English', () {
      expect(joinNames([], en), '');
      expect(joinNames(['toto'], en), 'toto');
      expect(joinNames(['toto', 'titi'], en), 'toto and titi');
      expect(joinNames(['toto', 'titi', 'tata'], en), 'toto, titi and tata');
    });

    test('only the first three names are written', () {
      expect(joinNames(['toto', 'titi', 'tata', 'tutu'], en), 'toto, titi, tata, ...');
      expect(joinNames(['toto', 'titi', 'tata', 'tutu', 'tete'], fr), 'toto, titi, tata, ...');
    });

    test('in French', () {
      expect(joinNames(['toto', 'titi'], fr), 'toto et titi');
      expect(joinNames(['toto', 'titi', 'tata'], fr), 'toto, titi et tata');
    });
  });

  group('messages', () {
    String message(List<String> winners, {bool french = false}) {
      final tr = french ? fr : en;
      return getWinnersMessage(winners, tr, winner: tr.winnerMessage, tied: tr.tiedWinnersMessage);
    }

    test('no message without winner', () {
      expect(message([]), '');
    });

    test('one winner', () {
      expect(message(['toto']), 'toto won the game');
      expect(message(['toto'], french: true), 'toto a gagné la partie');
    });

    test('winners that are tied', () {
      expect(message(['toto', 'titi']), 'toto and titi tied for the win');
      expect(message(['toto', 'titi', 'tata'], french: true), 'toto, titi et tata ont gagné la partie ex æquo');
    });

    test('the Skull King message with several captains', () {
      expect(en.skTiedEndMessage('toto and titi'), 'toto and titi are the Captains of the 7 Seas!');
      expect(fr.skTiedEndMessage('toto et titi'), 'toto et titi sont les Capitaines des 7 Mers !');
    });
  });
}
