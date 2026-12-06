import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/ui/screens/players/players_selection_state_notifier.dart';

void main() {
  late PlayersSelectionStateNotifier notifier;

  setUp(() {
    notifier = PlayersSelectionStateNotifier();
    for (final name in ['toto', 'titi', 'tata']) {
      notifier.addPlayer(name);
    }
  });

  List<String> names() => notifier.value.selectedPlayers.map((it) => it.name).toList();

  test('a player that is added gets the first free color', () {
    expect(notifier.value.selectedPlayers.map((it) => it.colorIndex), [0, 1, 2]);
  });

  test('a deleted player gives its color back, at the end of the free ones', () {
    notifier.deletePlayer(1);

    expect(names(), ['toto', 'tata']);
    expect(notifier.value.availableColorIndices.last, 1);
  });

  test('deleting a player does not modify the previous state', () {
    final before = notifier.value;
    final playersBefore = before.selectedPlayers.map((it) => it.name).toList();

    notifier.deletePlayer(0);

    expect(before.selectedPlayers.map((it) => it.name), playersBefore);
    expect(notifier.value, isNot(same(before)));
  });

  test('reordering the players moves one of them', () {
    notifier.reorderPlayers(0, 3);
    expect(names(), ['titi', 'tata', 'toto']);

    notifier.reorderPlayers(2, 0);
    expect(names(), ['toto', 'titi', 'tata']);
  });

  test('reordering the players does not modify the previous state', () {
    final before = notifier.value;

    notifier.reorderPlayers(0, 3);

    expect(before.selectedPlayers.map((it) => it.name), ['toto', 'titi', 'tata']);
  });

  test('players can be deleted and reordered right after the initial state', () {
    final fresh = PlayersSelectionStateNotifier()..addPlayer('toto');
    fresh.reorderPlayers(0, 1);
    fresh.deletePlayer(0);
    expect(fresh.value.selectedPlayers, isEmpty);
  });
}
