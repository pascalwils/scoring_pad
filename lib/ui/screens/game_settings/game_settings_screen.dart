import 'package:watch_it/watch_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../../../data/models/game_type.dart';
import '../../game_catalog_ui_repositories.dart';

class GameSettingsScreen extends WatchingWidget {
  static const String path = 'game-settings';

  final GameType gameType;

  const GameSettingsScreen({super.key, required this.gameType});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.settings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: settingsWidgetFactoryRepository[gameType]!(),
    );
  }
}
