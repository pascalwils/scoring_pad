import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/game_engines/skull_king_game_engine.dart';
import 'package:watch_it/watch_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../widgets/rules_widget.dart';
import '../../widgets/score_widget.dart';
import '../../widgets/widget_tools.dart';
import 'skull_king_end_screen.dart';
import 'skull_king_round_ui_state.dart';
import 'skull_king_round_view_model.dart';
import 'skull_king_ui_tools.dart';

class SkullKingRoundScreen extends WatchingWidget {
  static String path = "skull-king-round";

  const SkullKingRoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final viewModel = createOnce(
      () => SkullKingRoundViewModel(di<CurrentGameManager>()),
      dispose: (SkullKingRoundViewModel c) => c.dispose(),
    );

    final currentPageIndexNotifier = createOnce(() => ValueNotifier<int>(0));
    final currentPageIndex = watch(currentPageIndexNotifier).value;

    final uiState = watch(viewModel.uiState).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.skullking),
        leading: TextButton(
          onPressed: () => context.go('/'),
          child: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
        actions: _buildActions(context, tr, viewModel, uiState),
      ),
      bottomNavigationBar: _buildNavigationBar(tr, uiState, currentPageIndexNotifier),
      body: _buildBody(context, currentPageIndex, viewModel, uiState),
    );
  }

  NavigationBar? _buildNavigationBar(AppLocalizations tr, SkullKingRoundUiState? uiState, ValueNotifier<int> notifier) {
    if (uiState != null) {
      return NavigationBar(
        onDestinationSelected: (int index) {
          notifier.value = index;
        },
        selectedIndex: notifier.value,
        destinations: _makeDestinations(tr),
      );
    }
    return null;
  }

  List<Widget> _buildActions(
    BuildContext context,
    AppLocalizations tr,
    SkullKingRoundViewModel viewModel,
    SkullKingRoundUiState? uiState,
  ) {
    if (uiState != null) {
      return [
        SkullKingUiTools.buildEditRoundButton(context, uiState.currentRound, tr),
        // On the last round there is no next round
        if (!uiState.isGameEnd)
          TextButton(
            onPressed: () => WidgetTools.showNextRoundDialog(context, () async => viewModel.nextRound.runAsync()),
            child: Icon(Icons.navigate_next, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
        if (uiState.isGameEnd)
          TextButton(
            onPressed: uiState.isGameEnd
                ? () => _endGame(context, viewModel)
                : () => WidgetTools.showEndGameDialog(context, () => _endGame(context, viewModel)),
            child: Icon(Icons.check, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
      ];
    }
    return [];
  }

  List<Widget> _makeDestinations(AppLocalizations tr) {
    List<Widget> result = List.empty(growable: true);
    result.add(
      NavigationDestination(
        selectedIcon: const Icon(Icons.list),
        icon: const Icon(Icons.list_outlined),
        label: tr.rounds,
      ),
    );
    result.add(
      NavigationDestination(
        selectedIcon: const Icon(Icons.scoreboard),
        icon: const Icon(Icons.scoreboard_outlined),
        label: tr.scoreboard,
      ),
    );
    result.add(
      NavigationDestination(
        selectedIcon: const Icon(Icons.gavel),
        icon: const Icon(Icons.gavel_outlined),
        label: tr.rules,
      ),
    );
    return result;
  }

  Widget _buildBody(
    BuildContext context,
    int pageIndex,
    SkullKingRoundViewModel viewModel,
    SkullKingRoundUiState? uiState,
  ) {
    if (uiState != null) {
      switch (pageIndex) {
        case 0:
          return SkullKingUiTools.buildRoundListView(
            context,
            uiState.currentRound,
            uiState.roundData,
            viewModel.updateField,
            viewModel.updateCannonBall,
          );
        case 1:
          return ScoreWidget(state: uiState.scoreState);
        case 2:
          // The rules of the game, not the ones currently selected in the settings
          return RulesWidget(
            rulesFilename: SkullKingGameEngine.getRulesFilenameFor(uiState.roundData.parameters.rules),
          );
      }
    }
    return _buildBlankBody(context);
  }

  /// Ends the game, then shows the scoreboard (or goes back home if nothing was played).
  Future<void> _endGame(BuildContext context, SkullKingRoundViewModel viewModel) async {
    final finished = await viewModel.endGame.runAsync();
    if (context.mounted) {
      context.go(finished != null ? '/${SkullKingEndScreen.path}' : '/');
    }
  }

  Widget _buildBlankBody(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
