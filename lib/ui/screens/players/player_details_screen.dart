import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:talker/talker.dart';
import 'package:watch_it/watch_it.dart';

import '../../../common/pair.dart';
import '../../../l10n/app_localizations.dart';
import '../../../domain/models/game_statistics.dart';
import '../../../data/models/player.dart';
import '../../graphic_tools.dart';
import '../../managers/current_game_manager.dart';
import '../../translation_support.dart';
import 'player_edition_dialog.dart';
import '../../widgets/widget_tools.dart';
import '../../managers/player_manager.dart';
import 'player_error_displayer.dart';
import 'players_list_screen.dart';

final talker = Talker();

class PlayerDetailsScreen extends WatchingWidget {
  static String path = "player-details";

  final String playerName;

  const PlayerDetailsScreen({super.key, required this.playerName});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    final Player currentPlayer = Player(name: playerName);

    callOnce((_) {
      di<PlayerManager>().computeStatistics(currentPlayer);
    });

    final isFetching = watchValue((PlayerManager m) => m.computeStatistics.isRunning);
    final List<GameStatistics> statistics = watchValue((PlayerManager m) => m.computeStatistics);

    registerHandler(
      select: (PlayerManager m) => m.rename.errors,
      handler: (context, error, cancel) => PlayerErrorDisplayer.showError(context, error?.error),
    );
    registerHandler(
      select: (PlayerManager m) => m.remove.errors,
      handler: (context, error, cancel) => PlayerErrorDisplayer.showError(context, error?.error),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(playerName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final isEditable = await di<CurrentGameManager>().isPlayerEditable.runAsync(currentPlayer);
              if (context.mounted) {
                if (isEditable) {
                  final playerManager = di<PlayerManager>();
                  var player = await displayPlayerEditionDialog(context, currentPlayer, playerManager);
                  if (player != null && player.name != currentPlayer.name) {
                    try {
                      await playerManager.rename.runAsync(Pair(currentPlayer, player));
                    } catch (_) {
                      // The error is displayed by the handler registered above
                      return;
                    }
                    // This screen shows the old name: replace it by the screen of the renamed player
                    if (context.mounted) {
                      context.replace(
                        '/${PlayersListScreen.path}/${PlayerDetailsScreen.path}/${Uri.encodeComponent(player.name)}',
                      );
                    }
                  }
                } else {
                  await WidgetTools.showAlertDialog(
                    context: context,
                    title: tr.playerRenameDialogTitle,
                    content: [Text(tr.playerRenameContent)],
                  );
                }
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final isEditable = await di<CurrentGameManager>().isPlayerEditable.runAsync(currentPlayer);
              if (context.mounted) {
                if (isEditable) {
                  bool? confirm = await _showDeleteConfirmDialog(context, currentPlayer.name);
                  if (confirm != null && confirm) {
                    di<PlayerManager>().remove(currentPlayer);
                    if (!context.mounted) {
                      talker.warning("Context not mounted");
                      return;
                    }
                    context.pop();
                  }
                } else {
                  await WidgetTools.showAlertDialog(
                    context: context,
                    title: tr.playerDeleteDialogTitle,
                    content: [Text(tr.playerDeleteContent)],
                  );
                }
              }
            },
          ),
        ],
      ),
      body: statistics.isEmpty
          ? Center(child: isFetching ? const CircularProgressIndicator() : Text(tr.noGamePlayed))
          : ListView.separated(
              itemCount: statistics.length,
              itemBuilder: (context, index) {
                final stat = statistics[index];
                return ListTile(
                  leading: stat.type.getIcon(),
                  title: Text(stat.type.getName(tr)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tr.playerStatWonGames(stat.nbWon, stat.nbPlayed)),
                      Text(tr.playerStatScores(stat.scoreMax ?? 0, stat.scoreMin ?? 0)),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
    );
  }

  Future<bool?> _showDeleteConfirmDialog(BuildContext context, String playerName) async {
    AppLocalizations tr = AppLocalizations.of(context);
    return showDialog<bool?>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(tr.deletePlayer),
          content: Text(tr.deletePlayerMessage(playerName), softWrap: true),
          actions: [
            TextButton(child: Text(tr.no), onPressed: () => Navigator.pop(context, false)),
            TextButton(child: Text(tr.yes), onPressed: () => Navigator.pop(context, true)),
          ],
        );
      },
    );
  }
}
