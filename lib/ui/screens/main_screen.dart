import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';
import 'package:go_router/go_router.dart';

import '../../common/error_log.dart';
import '../../common/logger.dart';
import '../../data/models/game_state.dart';
import '../../l10n/app_localizations.dart';
import '../error_report_prompt.dart';
import '../game_catalog_ui_repositories.dart';
import '../managers/current_game_manager.dart';
import '../widgets/buttons_menu.dart';
import '../widgets/default_button.dart';
import '../widgets/widget_tools.dart';
import 'about_screen.dart';
import 'games_list_screen.dart';
import 'players/players_list_screen.dart';
import 'select_new_game_screen.dart';
import 'settings_screen.dart';

class MainScreen extends WatchingWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    callOnce((_) => di<CurrentGameManager>().resumeCurrentGame());
    // After an error in a previous use, offer to report it, once the screen is shown
    callOnce((context) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (errorReportingSupported && context.mounted) {
          unawaited(offerErrorReport(context, log: errorLog, prefs: di<PrefServiceShared>()));
        }
      });
    });

    final currentGame = watchValue((CurrentGameManager m) => m.currentGame);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.appTitle),
        actions: [IconButton(icon: const Icon(Icons.info), onPressed: () => context.push('/${AboutScreen.path}'))],
      ),
      // A finished game is kept in the manager for the end screen, but cannot be continued
      body: ButtonsMenu(_createEntries(tr, currentGame != null && currentGame.isInProgress ? currentGame : null)),
    );
  }

  List<ButtonsMenuItem> _createEntries(AppLocalizations tr, GameState? currentGame) {
    List<ButtonsMenuItem> entries = List.empty(growable: true);
    // The game can be continued only when the screen of its type is known
    final continuePath = roundScreenPathRepository[currentGame?.gameType];
    if (continuePath != null) {
      entries.add(
        ButtonsMenuItem(
          title: tr.continueGame,
          style: StyleEnum.filled,
          callback: (context) {
            context.go(continuePath);
          },
        ),
      );
    }
    entries.add(
      ButtonsMenuItem(
        title: tr.createNewGame,
        style: currentGame != null ? StyleEnum.filledTonal : StyleEnum.filled,
        callback: (context) {
          if (currentGame != null) {
            WidgetTools.showConfirmDialog(
              context,
              tr.newGameWarningMessage,
              (context) => context.go('/${SelectNewGameScreen.path}'),
            );
          } else {
            context.go('/${SelectNewGameScreen.path}');
          }
        },
      ),
    );
    entries.add(
      ButtonsMenuItem(
        title: tr.gamesList,
        style: StyleEnum.filledTonal,
        callback: (context) {
          context.go('/${GamesListScreen.path}');
        },
      ),
    );
    entries.add(
      ButtonsMenuItem(
        title: tr.playersList,
        style: StyleEnum.filledTonal,
        callback: (context) {
          context.go('/${PlayersListScreen.path}');
        },
      ),
    );
    entries.add(
      ButtonsMenuItem(
        title: tr.settings,
        style: StyleEnum.outlined,
        callback: (context) {
          context.go('/${SettingsScreen.path}');
        },
      ),
    );

    return entries;
  }
}
