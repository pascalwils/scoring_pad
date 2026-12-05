import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:screenshot/screenshot.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/game_state.dart';
import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../screenshot_sharing.dart';
import '../../winners.dart';
import '../../widgets/score_widget.dart';
import '../../widgets/score_widget_state.dart';
import 'skull_king_ui_mapper.dart';
import 'skull_king_ui_tools.dart';

class SkullKingEndScreen extends WatchingWidget {
  static String path = "skull-king-end";

  const SkullKingEndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final screenshotController = createOnce<ScreenshotController>(() => ScreenshotController());

    final currentGameState = watchValue((CurrentGameManager m) => m.currentGame);
    final state = _computeScoreState(currentGameState);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.scoreboard),
        leading: SkullKingUiTools.buildEditRoundButton(context, _getNbPlayedRounds(currentGameState), tr),
        actions: [
          TextButton(
            onPressed: () => shareScreenshot(screenshotController),
            child: Icon(Icons.share, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
          TextButton(
            // The game has already been saved when it was finished
            onPressed: () => context.go("/"),
            child: Icon(Icons.close, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
        ],
      ),
      body: Screenshot(
        controller: screenshotController,
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  getWinnersMessage(
                    getWinnerNames(state),
                    tr,
                    winner: tr.skEndMessage,
                    tied: tr.skTiedEndMessage,
                  ),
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
    final game = gameState?.game;
    if (game is SkullKingGame) {
      return SkullKingUiMapper.computeScoreState(game);
    }
    return ScoreWidgetState(scores: []);
  }

  /// Once a game is finished, its current round is the number of rounds played
  int _getNbPlayedRounds(GameState? gameState) {
    final game = gameState?.game;
    return game is SkullKingGame ? game.currentRound : 0;
  }
}
