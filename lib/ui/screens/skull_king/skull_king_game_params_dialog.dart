import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import '../../../data/models/game_player.dart';
import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_game_mode.dart';
import '../../../data/models/skull_king/skull_king_rules.dart';
import '../../../l10n/app_localizations.dart';
import '../../../settings/pref_keys.dart';
import '../../../game_engines/game_params.dart';
import '../../../game_engines/skull_king_game_params.dart';
import '../../widgets/default_button.dart';

/// Asks the number of cards dealt to each player at most, when it can be chosen (see
/// [SkullKingGame.canChooseMaxNbCards]): nothing is asked otherwise.
Future<GameParams?> askSkullKingGameParams(BuildContext context, List<GamePlayer> players) async {
  final pref = PrefService.of(context);
  final rules = SkullKingRules.fromString(pref.get<String>(skRulesPrefKey) ?? '');
  final mode = SkullKingGameMode.fromString(pref.get<String>(skModePrefKey) ?? '');
  if (!SkullKingGame.canChooseMaxNbCards(rules: rules, mode: mode, nbPlayers: players.length)) {
    return GameParams(players: players);
  }

  // The rounds of the mode have this number of cards at most
  final maxValue = mode.nbCards.reduce(max);
  final proposed = min(SkullKingGame.getDefaultMaxNbCards(players.length), maxValue);
  final maxNbCards = await showDialog<int>(
    context: context,
    builder: (context) => _MaxNbCardsDialog(initialValue: proposed, maxValue: maxValue),
  );
  return maxNbCards == null ? null : SkullKingGameParams(players: players, maxNbCards: maxNbCards);
}

class _MaxNbCardsDialog extends StatefulWidget {
  final int initialValue;
  final int maxValue;

  const _MaxNbCardsDialog({required this.initialValue, required this.maxValue});

  @override
  State<_MaxNbCardsDialog> createState() => _MaxNbCardsDialogState();
}

class _MaxNbCardsDialogState extends State<_MaxNbCardsDialog> {
  static const _minValue = 1;

  late int _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    final tr = AppLocalizations.of(context);
    final primary = Theme.of(context).colorScheme.primary;
    return AlertDialog(
      title: Text(tr.skMaxNbCards),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(tr.skMaxNbCardsMessage),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filled(
                style: ButtonStyle(backgroundColor: WidgetStateProperty.all<Color>(primary)),
                icon: const Icon(Icons.remove),
                onPressed: _value > _minValue ? () => setState(() => _value--) : null,
              ),
              SizedBox(
                width: 64,
                child: Text('$_value', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
              ),
              IconButton.filled(
                style: ButtonStyle(backgroundColor: WidgetStateProperty.all<Color>(primary)),
                icon: const Icon(Icons.add),
                onPressed: _value < widget.maxValue ? () => setState(() => _value++) : null,
              ),
            ],
          ),
        ],
      ),
      actions: [
        DefaultButton.text(label: tr.cancel, onPressed: () => Navigator.pop(context)),
        DefaultButton.text(label: tr.ok, onPressed: () => Navigator.pop(context, _value)),
      ],
    );
  }
}
