import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/common/pair.dart';
import 'package:scoring_pad/data/models/game.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/rules/player_name_rules.dart';
import 'package:scoring_pad/domain/use_cases/rename_player.dart';
import 'package:scoring_pad/game_engines/game_catalog.dart';

import '../../helpers/fakes.dart';

class FailingGamesRepository extends FakeGamesRepository {
  @override
  Future<void> renamePlayer(Pair<Player> pairOfPlayers) async => throw StateError('disk full');
}

Game _game(int id, List<String> names) =>
    (GameCatalog().getGameEngine(GameType.take5)!.createGame([
              for (int i = 0; i < names.length; i++) GamePlayer(name: names[i], colorIndex: i),
            ])
            as StandardGame)
        .copyWith(startTime: DateTime.fromMillisecondsSinceEpoch(id), finished: true);

Matcher _invalidName(PlayerNameError error) =>
    isA<InvalidPlayerNameException>().having((e) => e.error, 'error', error);

void main() {
  late FakePlayersRepository players;
  late FakeGamesRepository games;
  late RenamePlayer renamePlayer;

  setUp(() async {
    players = FakePlayersRepository();
    games = FakeGamesRepository();
    for (final name in ["John", "Jane", "Jim"]) {
      await players.add(Player(name: name));
    }
    renamePlayer = RenamePlayer(players, games);
  });

  Future<List<String>> playerNames() async => (await players.getAll()).map((p) => p.name).toList();

  test('renames the player in the players list and in the history', () async {
    await games.saveGame(_game(1, ["John", "Jane"]));
    await games.saveGame(_game(2, ["Jane", "Jim"]));

    await renamePlayer.execute(Player(name: "John"), Player(name: "Johnny"));

    expect(await playerNames(), unorderedEquals(["Johnny", "Jane", "Jim"]));
    final history = await games.getAll();
    final renamed = history.firstWhere((g) => g.getKey() == '1') as StandardGame;
    expect(renamed.players, [GamePlayer(name: "Johnny", colorIndex: 0), GamePlayer(name: "Jane", colorIndex: 1)]);
    final untouched = history.firstWhere((g) => g.getKey() == '2');
    expect(untouched.getPlayers().map((p) => p.name), ["Jane", "Jim"]);
  });

  test('trims the new name', () async {
    await renamePlayer.execute(Player(name: "John"), Player(name: "  Johnny  "));
    expect(await playerNames(), contains("Johnny"));
  });

  test('only the case of the name can change', () async {
    await games.saveGame(_game(1, ["John", "Jane"]));
    await renamePlayer.execute(Player(name: "John"), Player(name: "JOHN"));
    expect(await playerNames(), unorderedEquals(["JOHN", "Jane", "Jim"]));
    expect((await games.getAll()).single.getPlayers().first.name, "JOHN");
  });

  test('renaming to the same name does nothing', () async {
    await renamePlayer.execute(Player(name: "John"), Player(name: "John"));
    expect(await playerNames(), unorderedEquals(["John", "Jane", "Jim"]));
  });

  test('refuses the name of another player, whatever the case', () async {
    await expectLater(
      renamePlayer.execute(Player(name: "John"), Player(name: "jane")),
      throwsA(_invalidName(PlayerNameError.duplicate)),
    );
    expect(await playerNames(), unorderedEquals(["John", "Jane", "Jim"]));
  });

  test('refuses empty and too long names', () async {
    await expectLater(
      renamePlayer.execute(Player(name: "John"), Player(name: "   ")),
      throwsA(_invalidName(PlayerNameError.empty)),
    );
    await expectLater(
      renamePlayer.execute(Player(name: "John"), Player(name: "x" * (PlayerNameRules.maxLength + 1))),
      throwsA(_invalidName(PlayerNameError.tooLong)),
    );
  });

  test('refuses the reserved name', () async {
    await expectLater(
      renamePlayer.execute(Player(name: "John"), Player(name: " __ ")),
      throwsA(_invalidName(PlayerNameError.reserved)),
    );
    expect(await playerNames(), unorderedEquals(["John", "Jane", "Jim"]));
  });

  test('refuses an unknown player', () async {
    await expectLater(
      renamePlayer.execute(Player(name: "Nobody"), Player(name: "Somebody")),
      throwsA(isA<PlayerNotFoundException>()),
    );
  });

  test('refuses a name already used in a game by a player that was deleted', () async {
    // Alice is not in the players list anymore but still in the history
    await games.saveGame(_game(1, ["John", "Alice"]));

    await expectLater(
      renamePlayer.execute(Player(name: "John"), Player(name: "Alice")),
      throwsA(_invalidName(PlayerNameError.duplicate)),
    );
    expect(await playerNames(), contains("John"));
    expect((await games.getAll()).single.getPlayers().map((p) => p.name), ["John", "Alice"]);
  });

  test('reverts the players list if the history cannot be updated', () async {
    final failing = FailingGamesRepository();
    await failing.saveGame(_game(1, ["John", "Jane"]));

    await expectLater(
      RenamePlayer(players, failing).execute(Player(name: "John"), Player(name: "Johnny")),
      throwsA(isA<StateError>()),
    );

    expect(await playerNames(), unorderedEquals(["John", "Jane", "Jim"]));
  });
}
