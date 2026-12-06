import '../../common/pair.dart';
import '../../data/models/player.dart';
import '../repositories/games_repository.dart';
import '../repositories/players_repository.dart';
import '../rules/player_name_rules.dart';

/// Renames a player everywhere: in the players list and in the games history
/// (so that the statistics of the player are kept).
class RenamePlayer {
  final PlayersRepository _playersRepository;
  final GamesRepository _gamesRepository;

  RenamePlayer(this._playersRepository, this._gamesRepository);

  Future<void> execute(Player from, Player to) async {
    final newPlayer = Player(name: PlayerNameRules.normalize(to.name));

    final players = await _playersRepository.getAll();
    if (!players.any((it) => it.name == from.name)) {
      throw PlayerNotFoundException(from.name);
    }
    final error = PlayerNameRules.validate(newPlayer.name, players, renaming: from);
    if (error != null) {
      throw InvalidPlayerNameException(error);
    }
    if (newPlayer.name == from.name) {
      return;
    }

    // A deleted player can still be in the history: never end up with two players with the same name in a game
    final games = await _gamesRepository.getAll();
    final conflict = games.any((game) {
      final names = game.participants.map((it) => it.name);
      return names.contains(from.name) && names.contains(newPlayer.name);
    });
    if (conflict) {
      throw const InvalidPlayerNameException(PlayerNameError.duplicate);
    }

    await _playersRepository.rename(Pair(from, newPlayer));
    try {
      await _gamesRepository.renamePlayer(Pair(from, newPlayer));
    } catch (_) {
      // Do not leave the players list and the history out of sync
      await _playersRepository.rename(Pair(newPlayer, from));
      rethrow;
    }
  }
}
