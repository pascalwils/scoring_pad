import 'dart:core';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../../data/models/standard/standard_game.dart';
import '../../managers/current_game_manager.dart';
import 'standard_game_player_tile.dart';
import 'standard_game_round_data.dart';
import 'standard_game_round_edit_screen.dart';
import 'standard_game_round_screen.dart';
import 'standard_game_round_ui_mapper.dart';

class StandardGameUiTools {
  // Prevent construction of this utility class
  StandardGameUiTools._();

  static Column buildRoundListView(
    BuildContext context,
    int currentRound,
    StandardGameRoundData roundData,
    Function(int, int) callback,
    Widget? button,
  ) {
    final AppLocalizations tr = AppLocalizations.of(context);

    final textStyle = TextStyle(
      color: Theme.of(context).colorScheme.onPrimaryContainer,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 16),
              Text(tr.roundNumber(currentRound + 1), style: textStyle),
              Text(tr.roundTotal(roundData.total), style: textStyle),
              (button ?? const SizedBox(width: 16)),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: roundData.players.length,
            itemBuilder: (BuildContext context, int itemIndex) {
              return StandardGamePlayerTile(
                state: roundData.players[itemIndex],
                callback: (newScore) => callback(itemIndex, newScore),
                remainder: roundData.remainder,
              );
            },
          ),
        ),
      ],
    );
  }

  static Widget buildEditRoundButton(BuildContext context, int currentRound, AppLocalizations tr) {
    if (currentRound > 0) {
      final items = List<int>.generate(currentRound, (index) => index);
      return DropdownButtonHideUnderline(
        child: DropdownButton2<int>(
          customButton: Icon(Icons.undo, color: Theme.of(context).colorScheme.onPrimaryContainer),
          items: [
            ...items.map(
              (e) => DropdownItem<int>(
                value: e,
                child: Text(
                  tr.roundNumber(e + 1),
                  style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer),
                ),
              ),
            ),
          ],
          onChanged: (value) async {
            if (value != null) {
              final result = await context.push<StandardGameRoundData>(
                '/${StandardGameRoundScreen.path}/${StandardGameRoundEditScreen.path}/$value',
              );
              // null means the edition has been cancelled
              if (result != null) {
                await _applyRoundEdition(value, result);
              }
            }
          },
          dropdownStyleData: const DropdownStyleData(width: 100, padding: EdgeInsets.symmetric(vertical: 6)),
        ),
      );
    } else {
      return const SizedBox(width: 12);
    }
  }

  static Future<void> _applyRoundEdition(int roundIndex, StandardGameRoundData roundData) async {
    final manager = di<CurrentGameManager>();
    final game = manager.currentGame.value?.game;
    if (game is StandardGame) {
      await manager.saveCurrentGame(StandardGameUiMapper.updateGameRound(game, roundData, roundIndex: roundIndex));
    }
  }
}
