import '../../common/pair.dart';
import '../../data/models/player.dart';

abstract class PlayersRepository {
  Future<List<Player>> getAll();
  Future<void> add(Player player);
  Future<void> remove(Player player);
  Future<void> rename(Pair<Player> pairOfPlayers);
}
