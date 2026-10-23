import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:scoring_pad/common/pair.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/domain/models/game_statistics.dart';
import 'package:scoring_pad/domain/repositories/players_repository.dart';
import 'package:scoring_pad/domain/use_cases/compute_player_statistics.dart';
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
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    final result = await manager.loadAll.runAsync();
    expect(result, isEmpty);
  });

  test('load all players', () async {
    final repository = MockPlayersRepository();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    final result = await manager.loadAll.runAsync();
    expect(result, hasLength(1));
    expect(result.first.name, "John");
    expect(manager.players.value.first.name, "John");
  });

  test('add a player', () async {
    final repository = FakePlayersRepository();
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    expect(manager.players.value, isEmpty);
    await manager.add.runAsync(Player(name: "Jane"));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "Jane");
  });

  test('remove an unknon player', () async {
    final repository = FakePlayersRepository();
    repository.add(Player(name: "John"));
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    await manager.remove.runAsync(Player(name: "Jane"));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "John");
  });

  test('remove a player', () async {
    final repository = FakePlayersRepository();
    repository.add(Player(name: "John"));
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    await manager.remove.runAsync(Player(name: "John"));
    expect(manager.players.value, isEmpty);
  });

  test('rename a player', () async {
    final repository = FakePlayersRepository();
    repository.add(Player(name: "John"));
    final manager = PlayerManager(repository, MockComputePlayerStatistics());
    await manager.rename.runAsync(Pair(Player(name: "John"), Player(name: "Jane")));
    expect(manager.players.value, hasLength(1));
    expect(manager.players.value.first.name, "Jane");
  });

  test('compute empty statistics', () async {
    final repository = MockPlayersRepository();
    final computer = MockComputePlayerStatistics();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    when(computer.execute(Player(name: "John"))).thenAnswer((_) async => []);
    final manager = PlayerManager(repository, computer);
    final result = await manager.computeStatistics.runAsync(Player(name: "John"));
    expect(result, isEmpty);
  });

  test('compute statistics', () async {
    final repository = MockPlayersRepository();
    final computer = MockComputePlayerStatistics();
    when(repository.getAll()).thenAnswer((_) async => [Player(name: "John")]);
    when(computer.execute(Player(name: "John"))).thenAnswer((_) async => [GameStatistics(GameType.skullking)]);
    final manager = PlayerManager(repository, computer);
    final result = await manager.computeStatistics.runAsync(Player(name: "John"));
    expect(result, hasLength(1));
    expect(result.first.type, GameType.skullking);
  });
}
