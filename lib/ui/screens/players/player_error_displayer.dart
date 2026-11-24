import 'package:material_ui/material_ui.dart';

import '../../../domain/rules/player_name_rules.dart';
import '../../../l10n/app_localizations.dart';

class PlayerErrorDisplayer {
  static void showError(BuildContext context, Object? error) {
    if (error != null) {
      AppLocalizations tr = AppLocalizations.of(context);
      final message = switch (error) {
        InvalidPlayerNameException(:final error) => errorMessage(error, tr),
        PlayerNotFoundException() => tr.players_error_notFound,
        _ => tr.players_error_anotherError,
      };
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  static String errorMessage(PlayerNameError error, AppLocalizations tr) => switch (error) {
    PlayerNameError.empty => tr.players_error_empty,
    PlayerNameError.tooLong => tr.players_error_tooLong(PlayerNameRules.maxLength),
    PlayerNameError.duplicate => tr.players_error_duplicate,
    PlayerNameError.reserved => tr.players_error_reserved,
  };
}
