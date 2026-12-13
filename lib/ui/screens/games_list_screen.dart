import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:watch_it/watch_it.dart';

import '../../common/logger.dart';
import '../game_catalog_ui_repositories.dart';
import '../managers/current_game_manager.dart';
import '../managers/games_manager.dart';
import '../../l10n/app_localizations.dart';
import '../../data/models/game.dart';
import '../../data/models/player.dart';
import '../graphic_tools.dart';
import '../widgets/default_dismissible.dart';

class GamesListScreen extends WatchingWidget {
  static const String path = "games-list";

  const GamesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    callOnce((_) {
      di<GamesManager>().loadAllGames();
    });

    final isFetching = watchValue((GamesManager m) => m.loadAllGames.isRunning);

    final List<Game> games = watchValue((GamesManager m) => m.games);

    // Keys of the selected games. The selection mode is active as long as it is not empty.
    final selectionNotifier = createOnce(() => ValueNotifier<Set<String>>({}));
    final selectedKeys = watch(selectionNotifier).value;
    final selectionMode = selectedKeys.isNotEmpty;

    void toggleSelection(Game game) {
      final newSelection = Set<String>.of(selectedKeys);
      if (!newSelection.remove(game.key)) {
        newSelection.add(game.key);
      }
      selectionNotifier.value = newSelection;
    }

    return Scaffold(
      appBar: selectionMode
          ? AppBar(
              leading: IconButton(icon: const Icon(Icons.close), onPressed: () => selectionNotifier.value = {}),
              title: Text(tr.selectedGames(selectedKeys.length)),
              actions: [
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    final selectedGames = games.where((it) => selectedKeys.contains(it.key)).toList();
                    selectionNotifier.value = {};
                    _onDeleteGames(context, tr, selectedGames);
                  },
                ),
              ],
            )
          : AppBar(
              title: Text(tr.gamesList),
              leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
            ),
      body: games.isEmpty
          ? Center(child: isFetching ? const CircularProgressIndicator() : Text(tr.noGames))
          : ListView.separated(
              itemCount: games.length,
              itemBuilder: (context, index) {
                final game = games[index];
                final tile = _getContent(
                  context,
                  game,
                  selected: selectedKeys.contains(game.key),
                  onTap: selectionMode ? () => toggleSelection(game) : () => _openGame(context, game),
                  onLongPress: () => toggleSelection(game),
                );
                // Swiping is disabled while selecting games
                return selectionMode
                    ? KeyedSubtree(key: Key(game.key), child: tile)
                    : DefaultDismissible(
                        key: Key(game.key),
                        icon: Icons.delete,
                        onDismissed: () => _onDeleteGames(context, tr, [game]),
                        child: tile,
                      );
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
    );
  }

  String _getStringFromPlayers(List<Player> players) {
    return players.map((e) => e.name).join(", ");
  }

  Widget _getContent(
    BuildContext context,
    Game game, {
    required bool selected,
    required VoidCallback onTap,
    required VoidCallback onLongPress,
  }) {
    final locale = Localizations.localeOf(context).toString();
    // The time follows the 12 or 24 hour clock chosen in the settings of the system
    final timeFormat = MediaQuery.alwaysUse24HourFormatOf(context) ? DateFormat.Hms(locale) : DateFormat.jms(locale);
    return ListTile(
      selected: selected,
      selectedTileColor: Theme.of(context).colorScheme.secondaryContainer,
      onTap: onTap,
      onLongPress: onLongPress,
      title: Row(
        children: [
          Text(DateFormat.yMMMd(locale).format(game.startTime)),
          const SizedBox(width: 8),
          Text(timeFormat.format(game.startTime)),
        ],
      ),
      leading: game.gameType.getIcon(),
      subtitle: Text(_getStringFromPlayers(game.participants)),
      trailing: game.finished ? const Icon(Icons.done) : null,
    );
  }

  /// Shows the end screen of a finished game, or resumes a game that was not finished.
  Future<void> _openGame(BuildContext context, Game game) async {
    final type = game.gameType;
    final path = game.finished ? endScreenPathRepository[type] : roundScreenPathRepository[type];
    if (path == null) {
      talker.error("No screen to open a game of type $type");
      return;
    }
    final manager = di<CurrentGameManager>();
    try {
      if (game.finished) {
        await manager.viewFinishedGame(game);
      } else {
        await manager.resumeGame.runAsync(game);
      }
    } catch (e) {
      talker.error("Unable to open the game ${game.key}", e);
      return;
    }
    if (context.mounted) {
      context.go(path);
    }
  }

  void _onDeleteGames(BuildContext context, AppLocalizations tr, List<Game> games) {
    final manager = di<GamesManager>();
    // The games leave the list synchronously, the storage is updated in the background
    unawaited(manager.removeGames(games));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(tr.gamesDeleted(games.length)),
          // A snack bar with an action stays until it is used, unless told otherwise
          persist: false,
          action: SnackBarAction(label: tr.undo, onPressed: () => unawaited(manager.undoRemove())),
        ),
      );
  }
}
