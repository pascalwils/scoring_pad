import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/game_state.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../widgets/score_widget.dart';
import '../../widgets/score_widget_state.dart';
import 'standard_game_ui_tools.dart';

class StandardGameEndScreen extends WatchingWidget {
  static String path = "standard-end";

  const StandardGameEndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    final screenshotController = createOnce<ScreenshotController>(() => ScreenshotController());

    final currentGameState = watchValue((CurrentGameManager m) => m.currentGame);
    final state = _computeScoreState(currentGameState);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.scoreboard),
        leading: StandardGameUiTools.buildEditRoundButton(context, _getNbRounds(currentGameState), tr),
        actions: buildActionButtons(context, screenshotController),
      ),
      body: Screenshot(
        controller: screenshotController,
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  state.scores.isNotEmpty ? tr.winnerMessage(state.scores[0].player.name) : "",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Expanded(child: ScoreWidget(state: state)),
          ],
        ),
      ),
    );
  }

  ScoreWidgetState _computeScoreState(GameState? gameState) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is StandardGame) {
        return StandardGameUiTools.computeScoresFromGame(game);
      }
    }
    return ScoreWidgetState(scores: []);
  }

  int _getNbRounds(GameState? gameState) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is StandardGame) {
        if (game.rounds.isNotEmpty) {
          return game.rounds.first.length;
        }
      }
    }
    return 0;
  }

  List<Widget> buildActionButtons(BuildContext context, ScreenshotController controller) {
    final List<Widget> result = [];

    result.add(
      TextButton(
        onPressed: () async => _shareScreenshot(controller),
        child: Icon(Icons.share, color: Theme.of(context).colorScheme.onPrimaryContainer),
      ),
    );

    result.add(
      TextButton(
        onPressed: () async {
          di<CurrentGameManager>().endGame.runAsync();
          context.go("/");
        },
        child: Icon(Icons.close, color: Theme.of(context).colorScheme.onPrimaryContainer),
      ),
    );

    return result;
  }

  void _shareScreenshot(ScreenshotController controller) async {
    await controller.capture(delay: const Duration(milliseconds: 10)).then((Uint8List? image) async {
      if (image != null) {
        final directory = await getApplicationDocumentsDirectory();
        final imagePath = '${directory.path}/image.jpg';
        final imageFile = await File(imagePath).create();
        await imageFile.writeAsBytes(image);

        final params = ShareParams(files: [XFile(imagePath)]);

        await SharePlus.instance.share(params);
      }
    });
  }
}
