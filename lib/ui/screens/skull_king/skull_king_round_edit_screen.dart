import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/game_state.dart';
import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_game_parameters.dart';
import '../../../data/models/skull_king/skull_king_round_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import 'skull_king_round_data.dart';
import 'skull_king_ui_mapper.dart';
import 'skull_king_ui_tools.dart';

class SkullKingRoundEditScreen extends WatchingWidget {
  static const String path = "skull-king-round-edit";

  final int roundIndex;

  const SkullKingRoundEditScreen({super.key, required this.roundIndex});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    final currentGameState = di<CurrentGameManager>().currentGame.value;

    final roundDataNotifier = createOnce(() => ValueNotifier(_computeRoundData(currentGameState)));

    final roundData = watch(roundDataNotifier).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.skullking),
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
      body: SkullKingUiTools.buildRoundListView(
        context,
        roundIndex,
        roundData,
        (playerIndex, field, newValue) =>
            _updateScore(currentGameState, roundDataNotifier, playerIndex, field, newValue),
        (playerIndex, newCannonBall) =>
            _updateCannonBall(currentGameState, roundDataNotifier, playerIndex, newCannonBall),
      ),
    );
  }

  SkullKingRoundData _computeRoundData(GameState? gameState) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is SkullKingGame) {
        // The initial values are kept to show what has changed
        return SkullKingUiMapper.computeRoundData(game, roundIndex, keepInitialRound: true);
      }
    }
    return SkullKingRoundData(players: [], nbCards: 0, nbWon: 0, nbRounds: 0, parameters: SkullKingGameParameters());
  }

  void _updateScore(
    GameState? gameState,
    ValueNotifier<SkullKingRoundData> notifier,
    int playerIndex,
    SkullKingRoundField field,
    int newValue,
  ) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is SkullKingGame) {
        notifier.value = SkullKingUiMapper.updateScore(notifier.value, playerIndex, field, newValue);
      }
    }
  }

  void _updateCannonBall(
    GameState? gameState,
    ValueNotifier<SkullKingRoundData> notifier,
    int playerIndex,
    bool newValue,
  ) {
    if (gameState != null) {
      final game = gameState.game;
      if (game is SkullKingGame) {
        notifier.value = SkullKingUiMapper.updateCannonBall(notifier.value, playerIndex, newValue);
      }
    }
  }
}
