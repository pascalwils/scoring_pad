import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import 'data/repositories/current_game_repository_impl.dart';
import 'data/repositories/favorites_repository_impl.dart';
import 'data/repositories/games_repository_impl.dart';
import 'data/repositories/players_repository_impl.dart';
import 'data/sources/datasource.dart';
import 'domain/use_cases/compute_player_statistics.dart';
import 'domain/use_cases/rename_player.dart';
import 'domain/use_cases/resume_game.dart';
import 'domain/use_cases/start_game.dart';
import 'settings/pref_init.dart';
import 'ui/managers/current_game_manager.dart';
import 'ui/managers/favorite_manager.dart';
import 'ui/managers/games_manager.dart';
import 'ui/managers/player_manager.dart';

Future<void> setupDependencies() async {
  await initDatasource();

  final service = await prefServiceInit();

  di.registerSingleton<PrefServiceShared>(service);

  // Register repositories
  registerFavoritesRepository();
  registerGamesRepository();
  registerPlayersRepository();
  registerCurrentGameRepository();

  // Register use-cases
  di.registerFactory(() => StartGame(di()));
  di.registerFactory(() => ResumeGame(di()));
  di.registerFactory(() => ComputePlayerStatistics(di()));
  di.registerFactory(() => RenamePlayer(di(), di()));

  // Register managers
  registerCurrentGameManager(currentGameRepository: di(), gamesRepository: di(), startGame: di(), resumeGame: di());
  registerGamesManager(gamesRepository: di());
  registerFavoriteManager(repository: di());
  registerPlayerManager(playersRepository: di(), computePlayerStats: di(), renamePlayer: di());
}
