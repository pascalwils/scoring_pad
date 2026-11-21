import 'package:material_ui/material_ui.dart';

import '../../../domain/rules/player_name_rules.dart';

class PlayerErrorDisplayer {
  static void showError(BuildContext context, Object? error) {
    if (error != null) {
      final message = switch (error) {
        InvalidPlayerNameException(:final error) => errorMessage(error),
        PlayerNotFoundException() => 'Ce joueur n\'existe plus',
        _ => 'Une erreur est survenue',
      };
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  static String errorMessage(PlayerNameError error) => switch (error) {
    PlayerNameError.empty => 'Le nom ne peut pas être vide',
    PlayerNameError.tooLong => 'Maximum ${PlayerNameRules.maxLength} caractères',
    PlayerNameError.duplicate => 'Ce nom est déjà utilisé',
  };
}
