import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../game_engines/game_catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../data/game_category.dart';
import '../translation_support.dart';
import '../widgets/game_list_tile.dart';

class GamesByCategoryScreen extends WatchingWidget {
  static const String path = "games-by-category";

  final GameCategory category;

  const GamesByCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    final entries = GameCatalog().getGamesWithCategory(category);
    return Scaffold(
      appBar: AppBar(
        title: Text(category.getTitle(tr)),
        leading: TextButton(onPressed: () => context.pop(), child: const Icon(Icons.arrow_back)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: entries.length,
        itemBuilder: (BuildContext context, int index) {
          final entry = entries[index];
          return GameListTile(entry: entry);
        },
        separatorBuilder: (BuildContext context, int index) => const Divider(),
      ),
    );
  }
}
