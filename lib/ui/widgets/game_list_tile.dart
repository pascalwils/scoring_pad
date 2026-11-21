import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../l10n/app_localizations.dart';
import '../../data/models/game_type.dart';
import '../managers/favorite_manager.dart';
import '../graphic_tools.dart';
import '../screens/game_start_screen.dart';
import '../translation_support.dart';

class GameListTile extends WatchingWidget {
  final GameType entry;

  const GameListTile({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    callOnce((_) {
      di<FavoriteManager>().loadFavorites();
    });

    final favorites = watchValue((FavoriteManager m) => m.favorites);
    final isToggling = watchValue((FavoriteManager m) => m.toggleFavorite.isRunning);

    return ListTile(
      title: Text(entry.getName(tr)),
      leading: entry.getIcon(),
      onTap: () {
        final path = "/${GameStartScreen.path}/${entry.id.toString()}";
        context.go(path);
      },
      trailing: _buildFavoriteIcon(entry, favorites.isFavorite(entry), isToggling),
    );
  }

  Widget _buildFavoriteIcon(GameType entry, bool isFavorite, bool isToggling) {
    return IconButton(
      onPressed: isToggling ? null : () async => di<FavoriteManager>().toggleFavorite.runAsync(entry),
      icon: isToggling
          ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
          : Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? const Color(0xffff7785) : null,
            ),
    );
  }
}
