import 'package:command_it/command_it.dart';
import 'package:watch_it/watch_it.dart';

import '../../common/pair.dart';
import '../../data/models/player.dart';
import '../../domain/models/game_statistics.dart';
import '../../domain/repositories/players_repository.dart';
import '../../domain/rules/player_name_rules.dart';
import '../../domain/use_cases/compute_player_statistics.dart';
import '../../domain/use_cases/rename_player.dart';

class PlayerManager {
  final PlayersRepository _playersRepository;
  final ComputePlayerStatistics _computePlayerStatistics;
  final RenamePlayer _renamePlayer;

  final ListNotifier<Player> players = ListNotifier(data: []);

  late final Command<void, List<Player>> loadAll;
  late final Command<Player, void> add;
  late final Command<Player, void> remove;
  late final Command<Pair<Player>, void> rename;
  late final Command<Player, List<GameStatistics>> computeStatistics;

  PlayerManager(this._playersRepository, this._computePlayerStatistics, this._renamePlayer) {
    loadAll = Command.createAsyncNoParam<List<Player>>(() async {
      return _refreshPlayers();
    }, initialValue: []);

    add = Command.createAsyncNoResult<Player>((newPlayer) async {
      final player = Player(name: PlayerNameRules.normalize(newPlayer.name));
      final error = PlayerNameRules.validate(player.name, await _playersRepository.getAll());
      if (error != null) {
        throw InvalidPlayerNameException(error);
      }
      await _playersRepository.add(player);
      await _refreshPlayers();
    });

    remove = Command.createAsyncNoResult<Player>((player) async {
      await _playersRepository.remove(player);
      await _refreshPlayers();
    });

    rename = Command.createAsyncNoResult<Pair<Player>>((pairOfPlayers) async {
      await _renamePlayer.execute(pairOfPlayers.first, pairOfPlayers.second);
      await _refreshPlayers();
    });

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

  /// Validates a name for a new player, or for the player [renaming] if given
  PlayerNameError? validateName(String name, {Player? renaming}) =>
      PlayerNameRules.validate(name, players.value, renaming: renaming);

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
  required RenamePlayer renamePlayer,
}) {
  di.registerSingleton<PlayerManager>(
    PlayerManager(playersRepository, computePlayerStats, renamePlayer),
    dispose: (m) => m.dispose(),
  );
}
