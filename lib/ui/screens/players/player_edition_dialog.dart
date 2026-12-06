import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../../../domain/rules/player_name_rules.dart';
import '../../../l10n/app_localizations.dart';
import '../../../data/models/player.dart';
import '../../managers/player_manager.dart';
import '../../widgets/default_button.dart';
import 'player_error_displayer.dart';

Future<Player?> displayPlayerEditionDialog(BuildContext context, Player? player, PlayerManager manager) async {
  return showDialog<Player?>(
    context: context,
    builder: (context) => _PlayerEditionDialog(player: player, manager: manager),
  );
}

/// The controller of the text and whether the user typed are created once for the element of the dialog: they survive
/// a rebuild (keyboard, rotation) and are disposed with it. The error is not stored, it is deduced from the text.
class _PlayerEditionDialog extends WatchingWidget {
  final Player? player;
  final PlayerManager manager;

  const _PlayerEditionDialog({required this.player, required this.manager});

  @override
  Widget build(BuildContext context) {
    final tr = AppLocalizations.of(context);
    final textController = createOnce(
      () => TextEditingController(text: player?.name),
      dispose: (controller) => controller.dispose(),
    );
    final touchedNotifier = createOnce(() => ValueNotifier(false), dispose: (notifier) => notifier.dispose());
    // Adding or updating, according to the initial text
    final updating = createOnce(() => textController.text.isNotEmpty);
    final text = watch(textController).text;
    final touched = watch(touchedNotifier).value;

    // When editing a player, its own name is not a duplicate
    final error = manager.validateName(text, renaming: player);
    // Don't display empty error before the user enter text
    final showError = error != null && (touched || error != PlayerNameError.empty);
    // Read when the player is validated, not when the dialog was built
    Player result() => Player(name: PlayerNameRules.normalize(textController.text));

    return AlertDialog(
      content: TextFormField(
        controller: textController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: tr.playerName,
          errorText: showError ? PlayerErrorDisplayer.errorMessage(error, tr) : "",
          counterText: '',
        ),
        onChanged: (value) => touchedNotifier.value = true,
        onFieldSubmitted: (value) {
          if (error == null) {
            Navigator.pop(context, result());
          }
        },
      ),
      actions: [
        DefaultButton.text(label: tr.cancel, onPressed: () => Navigator.pop(context)),
        DefaultButton.text(
          label: updating ? tr.update : tr.add,
          onPressed: error == null ? () => Navigator.pop(context, result()) : null,
        ),
      ],
    );
  }
}
