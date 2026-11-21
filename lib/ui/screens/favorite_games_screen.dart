import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../managers/favorite_manager.dart';
import '../widgets/game_list_tile.dart';

class FavoriteGamesScreen extends WatchingWidget {
  static const String path = "favorites-games";

  const FavoriteGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    callOnce((_) {
      di<FavoriteManager>().loadFavorites();
    });

    final isFetching = watchValue((FavoriteManager m) => m.loadFavorites.isRunning);
    final favorites = watchValue((FavoriteManager m) => m.favorites);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.favoriteGames),
        leading: TextButton(onPressed: () => context.pop(), child: const Icon(Icons.arrow_back)),
      ),
      body: favorites.isEmpty()
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [if (isFetching) const CircularProgressIndicator() else Text(tr.noFavorites)],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: favorites.length(),
              itemBuilder: (BuildContext context, int index) {
                var entry = favorites.getFavorite(index);
                return GameListTile(entry: entry);
              },
              separatorBuilder: (BuildContext context, int index) => const Divider(),
            ),
    );
  }
}
