import 'package:flutter/material.dart';
import 'package:scoring_pad/domain/rules/player_name_rules.dart';
import 'package:scoring_pad/ui/screens/players/player_error_displayer.dart';

import '../../../l10n/app_localizations.dart';
import '../../../data/models/player.dart';
import '../../managers/player_manager.dart';
import '../../widgets/default_button.dart';

Future<Player?> displayPlayerEditionDialog(BuildContext context, Player? player, PlayerManager manager) async {
  AppLocalizations tr = AppLocalizations.of(context);
  return showDialog<Player?>(
    context: context,
    builder: (context) {
      final textController = TextEditingController();
      bool updated = textController.text.isNotEmpty;
      bool touched = false;
      PlayerNameError? error = manager.validateName(textController.text);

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
                errorText: showError ? PlayerErrorDisplayer.errorMessage(error!) : "",
                counterText: '',
              ),
              onChanged: (value) {
                setState(() {
                  touched = true;
                  error = manager.validateName(textController.text);
                });
              },
              onFieldSubmitted: (value) {
                if (error == null) {
                  Navigator.pop(context, Player(name: textController.text));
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
                        Navigator.pop(context, Player(name: textController.text));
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
