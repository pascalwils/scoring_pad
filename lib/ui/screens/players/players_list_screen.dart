import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_pad/ui/screens/players/player_error_displayer.dart';
import 'package:watch_it/watch_it.dart';

import '../../../l10n/app_localizations.dart';
import 'player_edition_dialog.dart';
import 'player_details_screen.dart';
import '../../managers/player_manager.dart';

class PlayersListScreen extends WatchingWidget {
  static const String path = "players-list";

  const PlayersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    callOnce((_) => di<PlayerManager>().loadAll());

    final isFetching = watchValue((PlayerManager m) => m.loadAll.isRunning);
    final players = watchValue((PlayerManager m) => m.players);

    registerHandler(
      select: (PlayerManager m) => m.add.errors,
      handler: (context, error, cancel) => PlayerErrorDisplayer.showError(context, error?.error),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.playersList),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: players.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [if (isFetching) const CircularProgressIndicator() else Text(tr.noPlayers)],
              ),
            )
          : ListView.separated(
              itemCount: players.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    final playerName = players[index].name;
                    // The name can contain characters that are special in a path (/, ?, #, %...)
                    context.go(
                      '/${PlayersListScreen.path}/${PlayerDetailsScreen.path}/${Uri.encodeComponent(playerName)}',
                    );
                  },
                  child: ListTile(title: Text(players[index].name)),
                );
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          if (context.mounted) {
            final playerManager = di<PlayerManager>();
            var player = await displayPlayerEditionDialog(context, null, playerManager);
            if (player != null) {
              playerManager.add(player);
            }
          }
        },
      ),
    );
  }
}
