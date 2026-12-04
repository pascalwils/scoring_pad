import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_round_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../managers/current_game_manager.dart';
import 'skull_king_player_tile.dart';
import 'skull_king_round_data.dart';
import 'skull_king_round_edit_screen.dart';
import 'skull_king_round_screen.dart';
import 'skull_king_ui_mapper.dart';

class SkullKingUiTools {
  // Prevent construction of this utility class
  SkullKingUiTools._();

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
              final result = await context.push<SkullKingRoundData>(
                '/${SkullKingRoundScreen.path}/${SkullKingRoundEditScreen.path}/$value',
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

  static Future<void> _applyRoundEdition(int roundIndex, SkullKingRoundData roundData) async {
    final manager = di<CurrentGameManager>();
    final game = manager.currentGame.value?.game;
    if (game is SkullKingGame) {
      await manager.saveCurrentGame(
        SkullKingUiMapper.updateGameRound(game: game, data: roundData, roundIndex: roundIndex),
      );
    }
  }

  static Widget buildRoundListView(
    BuildContext context,
    int currentRound,
    SkullKingRoundData roundData,
    Function(int, SkullKingRoundField, int) onFieldChange,
    Function(int, bool) onCannonBallFieldChange,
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
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(tr.roundOnTotal(currentRound + 1, roundData.nbRounds), style: textStyle),
              Text(tr.cards(roundData.nbCards), style: textStyle),
              Text(tr.tricks(roundData.nbWon), style: textStyle),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: roundData.players.length,
            itemBuilder: (BuildContext context, int playerIndex) {
              return SkullKingPlayerTile(
                state: roundData.players[playerIndex],
                playerIndex: playerIndex,
                onFieldChange: (SkullKingRoundField field, int newValue) {
                  onFieldChange(playerIndex, field, newValue);
                },
                onRascalFieldChange: (cannonball) {
                  onCannonBallFieldChange(playerIndex, cannonball);
                },
                parameters: roundData.parameters,
              );
            },
          ),
        ),
      ],
    );
  }
}
