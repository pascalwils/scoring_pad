import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../common/logger.dart';
import '../../../domain/use_cases/start_game.dart';
import '../../../game_engines/game_params.dart';
import '../../../l10n/app_localizations.dart';
import '../../../data/models/game_player.dart';
import '../../../data/models/game_type.dart';
import '../../../data/models/player.dart';
import '../../app_color_schemes.dart';
import '../../game_catalog_ui_repositories.dart';
import '../../managers/current_game_manager.dart';
import '../../managers/player_manager.dart';
import 'player_edition_dialog.dart';
import '../../widgets/player_palette.dart';
import 'players_selection_state.dart';
import 'players_selection_state_notifier.dart';

class PlayersSelectionScreen extends WatchingWidget {
  static const String path = "players-selection";

  final GameType gameType;
  final int minPlayers;
  final int maxPlayers;

  const PlayersSelectionScreen({super.key, required this.gameType, required this.minPlayers, required this.maxPlayers});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    final List<PlayerColorScheme> playerSchemes = Theme.of(context).colorScheme.playerSchemes;

    final stateNotifier = createOnce(() => PlayersSelectionStateNotifier());

    callOnce((_) {
      di<PlayerManager>().loadAll();
    });

    final state = watch(stateNotifier).value;
    final players = watchValue((PlayerManager m) => m.players);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.selectPlayers),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: state.isValid(minPlayers: minPlayers, maxPlayers: maxPlayers)
                ? () async {
                    final startScreenPath = roundScreenPathRepository[gameType];
                    if (startScreenPath != null) {
                      // Some games have something to choose once their players are known
                      final asker = gameParamsAskerRepository[gameType];
                      final gameParams = asker == null
                          ? GameParams(players: state.selectedPlayers)
                          : await asker(context, state.selectedPlayers);
                      if (gameParams == null) {
                        return;
                      }
                      try {
                        // Wait for the game to exist before showing the round screen
                        await di.get<CurrentGameManager>().startGame.runAsync(
                          StartGameParams(gameType, gameParams),
                        );
                      } catch (e) {
                        talker.error("Unable to start the game $gameType", e);
                        return;
                      }
                      if (context.mounted) {
                        context.go(startScreenPath);
                      }
                    }
                  }
                : null,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: state.selectedPlayers.isNotEmpty
                ? ReorderableListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    children: _getSelectedPlayerTiles(state.selectedPlayers, playerSchemes, stateNotifier),
                    onReorderItem: (int oldIndex, int newIndex) {
                      stateNotifier.reorderPlayers(oldIndex, newIndex);
                    },
                  )
                : Center(child: Text(tr.emptyPlayerList)),
          ),
          state.selectedPlayers.length < maxPlayers
              ? PlayerPalette.fromItems(_getPaletteItems(players, state), (String key) async {
                  if (key == PlayerPalette.addButtonKey) {
                    if (context.mounted) {
                      final playerManager = di<PlayerManager>();
                      var player = await displayPlayerEditionDialog(context, null, playerManager);
                      if (player != null) {
                        playerManager.add(player);
                        stateNotifier.addPlayer(player.name);
                      }
                    }
                  } else {
                    stateNotifier.addPlayer(key);
                  }
                })
              : Container(),
        ],
      ),
    );
  }

  List<Widget> _getSelectedPlayerTiles(
    List<GamePlayer> players,
    List<PlayerColorScheme> schemes,
    PlayersSelectionStateNotifier notifier,
  ) {
    final List<Widget> result = List.empty(growable: true);
    for (int i = 0; i < players.length; i++) {
      final player = players[i];
      result.add(
        ListTile(
          key: Key('$i'),
          leading: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: schemes[player.colorIndex].base,
              shape: BoxShape.circle,
              border: Border.all(width: 1, color: Colors.white),
            ),
          ),
          title: Text(player.name),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              notifier.deletePlayer(i);
            },
          ),
        ),
      );
    }
    return result;
  }

  List<Player> _getPaletteItems(List<Player> players, PlayersSelectionState state) {
    return players.where((e) => !state.contains(e)).toList();
  }
}
