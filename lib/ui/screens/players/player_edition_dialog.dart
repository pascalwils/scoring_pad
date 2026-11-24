import 'package:material_ui/material_ui.dart';

import '../../../domain/rules/player_name_rules.dart';
import '../../../l10n/app_localizations.dart';
import '../../../data/models/player.dart';
import '../../managers/player_manager.dart';
import '../../widgets/default_button.dart';
import 'player_error_displayer.dart';

Future<Player?> displayPlayerEditionDialog(BuildContext context, Player? player, PlayerManager manager) async {
  AppLocalizations tr = AppLocalizations.of(context);
  return showDialog<Player?>(
    context: context,
    builder: (context) {
      final textController = TextEditingController(text: player?.name);
      bool updated = textController.text.isNotEmpty;
      bool touched = false;
      // When editing a player, its own name is not a duplicate
      PlayerNameError? error = manager.validateName(textController.text, renaming: player);

      return StatefulBuilder(
        // Wrap with StatefulBuilder for managing state
        builder: (context, setState) {
          // Don't display empty error before the user enter text
          final showError = error != null && (touched || error != PlayerNameError.empty);
          return AlertDialog(
            content: TextFormField(
              controller: textController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: tr.playerName,
                errorText: showError ? PlayerErrorDisplayer.errorMessage(error!, tr) : "",
                counterText: '',
              ),
              onChanged: (value) {
                setState(() {
                  touched = true;
                  error = manager.validateName(textController.text, renaming: player);
                });
              },
              onFieldSubmitted: (value) {
                if (error == null) {
                  Navigator.pop(context, Player(name: PlayerNameRules.normalize(textController.text)));
                }
              },
            ),
            actions: [
              DefaultButton.text(
                label: tr.cancel,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              DefaultButton.text(
                label: updated ? tr.update : tr.add,
                onPressed: error == null
                    ? () {
                        Navigator.pop(context, Player(name: PlayerNameRules.normalize(textController.text)));
                      }
                    : null,
              ),
            ],
          );
        },
      );
    },
  );
}
