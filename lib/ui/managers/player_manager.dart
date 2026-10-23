import 'package:command_it/command_it.dart';
import 'package:watch_it/watch_it.dart';

import '../../common/pair.dart';
import '../../data/models/player.dart';
import '../../domain/models/game_statistics.dart';
import '../../domain/repositories/players_repository.dart';
import '../../domain/rules/player_name_rules.dart';
import '../../domain/use_cases/compute_player_statistics.dart';

class PlayerManager {
  final PlayersRepository _playersRepository;
  final ComputePlayerStatistics _computePlayerStatistics;

  final ListNotifier<Player> players = ListNotifier(data: []);

  late final Command<void, List<Player>> loadAll;
  late final Command<Player, void> add;
  late final Command<Player, void> remove;
  late final Command<Pair<Player>, void> rename;
  late final Command<Player, List<GameStatistics>> computeStatistics;

  PlayerManager(this._playersRepository, this._computePlayerStatistics) {
    loadAll = Command.createAsyncNoParam<List<Player>>(() async {
      return _refreshPlayers();
    }, initialValue: []);

    add = Command.createAsyncNoResult<Player>((newPlayer) async {
      await _playersRepository.add(newPlayer);
      _refreshPlayers();
    }, restriction: loadAll.isRunningSync);

    remove = Command.createAsyncNoResult<Player>((player) async {
      await _playersRepository.remove(player);
      _refreshPlayers();
    }, restriction: loadAll.isRunningSync);

    rename = Command.createAsyncNoResult<Pair<Player>>((pairOfPlayers) async {
      await _playersRepository.rename(pairOfPlayers);
      _refreshPlayers();
    }, restriction: loadAll.isRunningSync);

    computeStatistics = Command.createAsync<Player, List<GameStatistics>>(
      (player) async => _computePlayerStatistics.execute(player),
      initialValue: [],
    );
  }

  void dispose() {
    loadAll.dispose();
    add.dispose();
    remove.dispose();
    rename.dispose();
    computeStatistics.dispose();
  }

  PlayerNameError? validateName(String name) => PlayerNameRules.validate(name, players.value);

  Future<List<Player>> _refreshPlayers() async {
    final result = await _playersRepository.getAll();
    players.clear();
    players.addAll([...result]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase())));
    return result;
  }
}

void registerPlayerManager({
  required PlayersRepository playersRepository,
  required ComputePlayerStatistics computePlayerStats,
}) {
  di.registerSingleton<PlayerManager>(
    PlayerManager(playersRepository, computePlayerStats),
    dispose: (m) => m.dispose(),
  );
}
