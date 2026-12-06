import 'package:flutter_test/flutter_test.dart';
import 'package:listen_it/listen_it.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:scoring_pad/common/pair.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/domain/models/game_statistics.dart';
import 'package:scoring_pad/domain/repositories/players_repository.dart';
import 'package:scoring_pad/domain/rules/player_name_rules.dart';
import 'package:scoring_pad/domain/use_cases/compute_player_statistics.dart';
import 'package:scoring_pad/domain/use_cases/rename_player.dart';
import 'package:scoring_pad/ui/managers/player_manager.dart';

import '../../helpers/fakes.dart';
import 'player_manager_test.mocks.dart';

@GenerateMocks(
  [],
  customMocks: [
    MockSpec<PlayersRepository>(as: #MockPlayersRepository),
    MockSpec<ComputePlayerStatistics>(as: #MockComputePlayerStatistics),
  ],
)
void main() {
  test('load empty players', () async {
    final repository = MockPlayersRepository();
    when(repository.getAll()).thenAnswer((_) async => []);
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    final result = await manager.loadAll.runAsync();
    expect(result, isEmpty);
  });

  test('load all players', () async {
    final repository = MockPlayersRepository();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    final result = await manager.loadAll.runAsync();
    expect(result, hasLength(1));
    expect(result.first.name, "John");
    expect(manager.players.value.first.name, "John");
  });

  test('add a player', () async {
    final repository = FakePlayersRepository();
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    expect(manager.players.value, isEmpty);
    await manager.add.runAsync(Player(name: "Jane"));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "Jane");
  });

  test('remove an unknon player', () async {
    final repository = FakePlayersRepository();
    await repository.add(Player(name: "John"));
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    await manager.remove.runAsync(Player(name: "Jane"));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "John");
  });

  test('remove a player', () async {
    final repository = FakePlayersRepository();
    await repository.add(Player(name: "John"));
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    await manager.remove.runAsync(Player(name: "John"));
    expect(manager.players.value, isEmpty);
  });

  test('rename a player', () async {
    final repository = FakePlayersRepository();
    await repository.add(Player(name: "John"));
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    await manager.rename.runAsync(Pair(Player(name: "John"), Player(name: "Jane")));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "Jane");
  });

  test('add a player trims its name', () async {
    final repository = FakePlayersRepository();
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    await manager.add.runAsync(Player(name: "  Jane "));
    expect(manager.players.value.single.name, "Jane");
  });

  test('add a player with an existing name is refused', () async {
    final repository = FakePlayersRepository();
    await repository.add(Player(name: "John"));
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    // Like the screens do: a local error handler must exist
    manager.add.errors.listen((error, _) {});
    await expectLater(
      manager.add.runAsync(Player(name: "john")),
      throwsA(isA<InvalidPlayerNameException>().having((e) => e.error, 'error', PlayerNameError.duplicate)),
    );
    expect(await repository.getAll(), hasLength(1));
  });

  test('add a player with the reserved name is refused', () async {
    final repository = FakePlayersRepository();
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    manager.add.errors.listen((error, _) {});
    await expectLater(
      manager.add.runAsync(Player(name: "__")),
      throwsA(isA<InvalidPlayerNameException>().having((e) => e.error, 'error', PlayerNameError.reserved)),
    );
    expect(await repository.getAll(), isEmpty);
  });

  test('a player can be renamed with another case, and the name check ignores the player itself', () async {
    final repository = FakePlayersRepository();
    await repository.add(Player(name: "john"));
    await repository.add(Player(name: "Jane"));
    final manager = PlayerManager(
      repository,
      MockComputePlayerStatistics(),
      RenamePlayer(repository, FakeGamesRepository()),
    );
    await manager.loadAll.runAsync();

    expect(manager.validateName("John", renaming: Player(name: "john")), isNull);
    expect(manager.validateName("john"), PlayerNameError.duplicate);
    expect(manager.validateName("jane", renaming: Player(name: "john")), PlayerNameError.duplicate);

    await manager.rename.runAsync(Pair(Player(name: "john"), Player(name: "John")));
    expect(manager.players.value.map((p) => p.name), ["Jane", "John"]);
  });

  test('compute empty statistics', () async {
    final repository = MockPlayersRepository();
    final computer = MockComputePlayerStatistics();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    when(computer.execute(Player(name: "John"))).thenAnswer((_) async => []);
    final manager = PlayerManager(repository, computer, RenamePlayer(repository, FakeGamesRepository()));
    final result = await manager.computeStatistics.runAsync(Player(name: "John"));
    expect(result, isEmpty);
  });

  test('compute statistics', () async {
    final repository = MockPlayersRepository();
    final computer = MockComputePlayerStatistics();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    when(computer.execute(Player(name: "John"))).thenAnswer((_) async => [GameStatistics(GameType.skullking)]);
    final manager = PlayerManager(repository, computer, RenamePlayer(repository, FakeGamesRepository()));
    final result = await manager.computeStatistics.runAsync(Player(name: "John"));
    expect(result, hasLength(1));
    expect(result.first.type, GameType.skullking);
  });
}
