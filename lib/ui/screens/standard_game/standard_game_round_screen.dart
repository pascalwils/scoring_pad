import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../translation_support.dart';
import '../../widgets/rules_widget.dart';
import '../../widgets/score_widget.dart';
import '../../widgets/widget_tools.dart';
import 'standard_game_round_view_model.dart';
import 'standard_game_end_screen.dart';
import 'standard_game_round_ui_state.dart';
import 'standard_game_ui_tools.dart';

class StandardGameRoundScreen extends WatchingWidget {
  static const String path = "standard-round";

  const StandardGameRoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final viewModel = createOnce(
      () => StandardGameRoundViewModel(di<CurrentGameManager>()),
      dispose: (StandardGameRoundViewModel c) => c.dispose(),
    );

    final currentPageIndexNotifier = createOnce(() => ValueNotifier<int>(0));
    final currentPageIndex = watch(currentPageIndexNotifier).value;

    final uiState = watch(viewModel.uiState).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle(tr, uiState)),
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

  String _getTitle(AppLocalizations tr, StandardGameRoundUiState? viewModel) {
    if (viewModel != null) {
      return viewModel.gameType.getName(tr);
    }
    return "";
  }

  NavigationBar? _buildNavigationBar(
    AppLocalizations tr,
    StandardGameRoundUiState? uiState,
    ValueNotifier<int> notifier,
  ) {
    if (uiState != null) {
      return NavigationBar(
        onDestinationSelected: (int index) {
          notifier.value = index;
        },
        selectedIndex: notifier.value,
        destinations: _makeDestinations(tr, uiState.rulesFilename != null),
      );
    }
    return null;
  }

  List<Widget> _buildActions(
    BuildContext context,
    AppLocalizations tr,
    StandardGameRoundViewModel viewModel,
    StandardGameRoundUiState? uiState,
  ) {
    if (uiState != null) {
      return [
        StandardGameUiTools.buildEditRoundButton(context, uiState.currentRound, tr),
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

  List<Widget> _makeDestinations(AppLocalizations tr, bool hasRules) {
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
    if (hasRules) {
      result.add(
        NavigationDestination(
          selectedIcon: const Icon(Icons.gavel),
          icon: const Icon(Icons.gavel_outlined),
          label: tr.rules,
        ),
      );
    }
    return result;
  }

  Widget _buildBody(
    BuildContext context,
    int pageIndex,
    StandardGameRoundViewModel viewModel,
    StandardGameRoundUiState? uiState,
  ) {
    if (uiState != null) {
      switch (pageIndex) {
        case 0:
          return StandardGameUiTools.buildRoundListView(
            context,
            uiState.currentRound,
            uiState.roundData,
            viewModel.updateRoundScore,
            _buildNextRoundOrEndGameButton(context, viewModel, uiState),
          );
        case 1:
          return ScoreWidget(state: uiState.scoreState);
        case 2:
          return RulesWidget(rulesFilename: uiState.rulesFilename);
      }
    }
    return _buildBlankBody(context);
  }

  Widget _buildNextRoundOrEndGameButton(
    BuildContext context,
    StandardGameRoundViewModel viewModel,
    StandardGameRoundUiState uiState,
  ) {
    if (uiState.isGameEnd) {
      return TextButton(onPressed: () => _endGame(context, viewModel), child: const Icon(Icons.check));
    }

    return TextButton(
      onPressed: uiState.canEndCurrentRound
          ? () => WidgetTools.showNextRoundDialog(context, () async => viewModel.nextRound.runAsync())
          : null,
      child: const Icon(Icons.navigate_next),
    );
  }

  /// Ends the game, then shows the scoreboard (or goes back home if nothing was played).
  Future<void> _endGame(BuildContext context, StandardGameRoundViewModel viewModel) async {
    final finished = await viewModel.endGame.runAsync();
    if (context.mounted) {
      context.go(finished != null ? '/${StandardGameEndScreen.path}' : '/');
    }
  }

  Widget _buildBlankBody(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
