import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/game_state.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../translation_support.dart';
import 'standard_game_round_data.dart';
import 'standard_game_round_ui_mapper.dart';
import 'standard_game_ui_tools.dart';

class StandardGameRoundEditScreen extends WatchingWidget {
  static const String path = "standard-round-edit";

  final int roundIndex;

  const StandardGameRoundEditScreen({super.key, required this.roundIndex});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    final currentGameState = di<CurrentGameManager>().currentGame.value;

    final roundDataNotifier = createOnce(() => ValueNotifier(_computeRoundData(currentGameState)));

    final roundData = watch(roundDataNotifier).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(currentGameState != null ? currentGameState.gameType!.getName(tr) : ""),
        leading: TextButton(
          onPressed: () => context.pop(),
          child: Icon(Icons.close, color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.pop(roundData);
            },
            child: Icon(Icons.check, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
        ],
      ),
      body: StandardGameUiTools.buildRoundListView(
        context,
        roundIndex,
        roundData,
        (playerIndex, newScore) => _updateScore(currentGameState, roundDataNotifier, playerIndex, newScore),
        null,
      ),
    );
  }

  StandardGameRoundData _computeRoundData(GameState? gameState) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is StandardGame) {
        return StandardGameUiMapper.computeRoundData(game, roundIndex);
      }
    }
    return StandardGameRoundData(players: [], total: 0);
  }

  void _updateScore(
    GameState? gameState,
    ValueNotifier<StandardGameRoundData> notifier,
    int playerIndex,
    int newScore,
  ) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is StandardGame) {
        notifier.value = StandardGameUiMapper.updateScore(game.parameters, notifier.value, playerIndex, newScore);
      }
    }
  }
}
