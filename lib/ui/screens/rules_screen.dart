import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../game_engines/game_catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../data/models/game_type.dart';
import '../widgets/rules_widget.dart';

class RulesScreen extends WatchingWidget {
  static const String path = "rules";

  final GameType gameType;

  const RulesScreen({super.key, required this.gameType});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.rules),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: RulesWidget(rulesFilename: GameCatalog().getGameEngine(gameType)?.getRulesFilename()),
    );
  }
}
