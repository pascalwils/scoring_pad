import 'package:hive_ce/hive.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../domain/repositories/players_repository.dart';
import '../models/player.dart';
import '../../common/pair.dart';
import '../sources/datasource.dart';

final talker = Talker();

class PlayersRepositoryImpl extends PlayersRepository {
  @override
  Future<List<Player>> getAll() async {
    final box = Hive.box(playerBoxName);
    return box.keys.map((e) => Player(name: e.toString())).toList();
  }

  @override
  Future<void> add(Player player) async {
    final box = Hive.box(playerBoxName);
    await box.put(player.name, 0);
    talker.debug("Add player ${player.name} to database.");
  }

  @override
  Future<void> remove(Player player) async {
    final box = Hive.box(playerBoxName);
    await box.delete(player.name);
    talker.debug("remove player ${player.name} from database.");
  }

  @override
  Future<void> rename(Pair<Player> pairOfPlayers) async {
    if (pairOfPlayers.first.name == pairOfPlayers.second.name) {
      return;
    }
    final box = Hive.box(playerBoxName);
    // Add the new name first: an interruption must never lose the player
    await box.put(pairOfPlayers.second.name, 0);
    await box.delete(pairOfPlayers.first.name);
    talker.debug("Rename player ${pairOfPlayers.first.name} to ${pairOfPlayers.second.name} in database.");
  }
}

void registerPlayersRepository() {
  di.registerSingleton<PlayersRepository>(PlayersRepositoryImpl());
}
