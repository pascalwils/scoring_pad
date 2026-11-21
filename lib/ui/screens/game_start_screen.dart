import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../game_engines/game_catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../data/models/game_type.dart';
import '../translation_support.dart';
import '../widgets/buttons_menu.dart';
import '../widgets/default_button.dart';
import '../game_catalog_ui_repositories.dart';
import 'game_settings/game_settings_screen.dart';
import 'players/players_selection_screen.dart';
import 'rules_screen.dart';
import 'select_new_game_screen.dart';

class GameStartScreen extends WatchingWidget {
  static const String path = "game-start";
  static const int defaultMin = 2;
  static const int defaultMax = 8;

  final GameType gameType;

  const GameStartScreen({super.key, required this.gameType});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    List<ButtonsMenuItem> entries = List.empty(growable: true);
    entries.add(
      ButtonsMenuItem(
        title: tr.selectPlayers,
        style: StyleEnum.filled,
        callback: (context) {
          final bounds = GameCatalog().getGameEngine(gameType)?.getPlayerNumberBounds();
          final nbMinPlayers = bounds?.min ?? defaultMin;
          final nbMaxPlayers = bounds?.max ?? defaultMax;
          context.push(
            '/${GameStartScreen.path}/${gameType.id}/${PlayersSelectionScreen.path}/$nbMinPlayers/$nbMaxPlayers',
          );
        },
      ),
    );
    if (settingsWidgetFactoryRepository[gameType] != null) {
      entries.add(
        ButtonsMenuItem(
          title: tr.settings,
          style: StyleEnum.filledTonal,
          callback: (context) => context.go('/${GameStartScreen.path}/${gameType.id}/${GameSettingsScreen.path}'),
        ),
      );
    }
    if (GameCatalog().getGameEngine(gameType)?.getRulesFilename() != null) {
      entries.add(
        ButtonsMenuItem(
          title: tr.rules,
          style: StyleEnum.filledTonal,
          callback: (context) => context.go('/${GameStartScreen.path}/${gameType.id}/${RulesScreen.path}'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(gameType.getName(tr)),
        leading: TextButton(
          onPressed: () => context.go('/${SelectNewGameScreen.path}'),
          child: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
      ),
      body: ButtonsMenu(entries),
    );
  }
}
