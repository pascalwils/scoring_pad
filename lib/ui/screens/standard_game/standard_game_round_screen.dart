import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../domain/repositories/games_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import '../../translation_support.dart';
import '../../widgets/rules_widget.dart';
import '../../widgets/score_widget.dart';
import '../../widgets/widget_tools.dart';
import 'standard_game_round_controller.dart';
import 'standard_game_end_screen.dart';
import 'standard_game_round_view_model.dart';
import 'standard_game_ui_tools.dart';

class StandardGameRoundScreen extends WatchingWidget {
  static String path = "standard-round";

  const StandardGameRoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final controller = createOnce(() => StandardGameRoundController(di<CurrentGameManager>(), di<GamesRepository>()));

    final currentPageIndexNotifier = createOnce(() => ValueNotifier<int>(0));
    final currentPageIndex = watch(currentPageIndexNotifier).value;

    final viewModel = watch(controller.viewModel).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle(tr, viewModel)),
        leading: TextButton(
          onPressed: () => context.go('/'),
          child: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
        actions: _buildActions(context, tr, controller, viewModel),
      ),
      bottomNavigationBar: _buildNavigationBar(tr, viewModel, currentPageIndexNotifier),
      body: _buildBody(context, currentPageIndex, controller, viewModel),
    );
  }

  String _getTitle(AppLocalizations tr, StandardGameRoundViewModel? viewModel) {
    if (viewModel != null) {
      return viewModel.gameType.getName(tr);
    }
    return "";
  }

  NavigationBar? _buildNavigationBar(
    AppLocalizations tr,
    StandardGameRoundViewModel? viewModel,
    ValueNotifier<int> notifier,
  ) {
    if (viewModel != null) {
      return NavigationBar(
        onDestinationSelected: (int index) {
          notifier.value = index;
        },
        selectedIndex: notifier.value,
        destinations: _makeDestinations(tr, viewModel.rulesFilename != null),
      );
    }
    return null;
  }

  List<Widget> _buildActions(
    BuildContext context,
    AppLocalizations tr,
    StandardGameRoundController controller,
    StandardGameRoundViewModel? viewModel,
  ) {
    if (viewModel != null) {
      return [
        StandardGameUiTools.buildEditRoundButton(context, viewModel.currentRound, tr),
        TextButton(
          onPressed: viewModel.isGameEnd
              ? () => controller.endGame(context)
              : () => WidgetTools.showEndGameDialog(context, () async {
                  final finished = await controller.endGame.runAsync();
                  if (context.mounted) {
                    if (finished != null) {
                      context.go('/${StandardGameEndScreen.path}');
                    } else {
                      context.go('/');
                    }
                  }
                }),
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
    StandardGameRoundController controller,
    StandardGameRoundViewModel? viewModel,
  ) {
    if (viewModel != null) {
      switch (pageIndex) {
        case 0:
          return StandardGameUiTools.buildRoundListView(
            context,
            viewModel.currentRound,
            viewModel.roundData,
            controller.updateRoundScore,
            _buildNextRoundOrEndGameButton(context, controller, viewModel),
          );
        case 1:
          return ScoreWidget(state: viewModel.scoreState);
        case 2:
          return RulesWidget(rulesFilename: viewModel.rulesFilename);
      }
    }
    return _buildBlankBody(context);
  }

  Widget _buildNextRoundOrEndGameButton(
    BuildContext context,
    StandardGameRoundController controller,
    StandardGameRoundViewModel viewModel,
  ) {
    if (viewModel.isGameEnd) {
      TextButton(onPressed: () => controller.endGame(context), child: const Icon(Icons.check));
    }

    return TextButton(
      onPressed: viewModel.canEndCurrentRound
          ? () => WidgetTools.showNextRoundDialog(context, () async => controller.nextRound.runAsync())
          : null,
      child: const Icon(Icons.navigate_next),
    );
  }

  Widget _buildBlankBody(BuildContext context) {
    return Center(child: const Text("Fetch current game"));
  }
}
