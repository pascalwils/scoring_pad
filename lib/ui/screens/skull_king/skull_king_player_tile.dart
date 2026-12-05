import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import '../../../data/models/skull_king/skull_king_game.dart';
import '../../../data/models/skull_king/skull_king_game_parameters.dart';
import '../../../data/models/skull_king/skull_king_player_round.dart';
import '../../../data/models/skull_king/skull_king_round_field.dart';
import '../../../data/models/skull_king/skull_king_rules.dart';
import '../../../l10n/app_localizations.dart';
import '../../../settings/pref_keys.dart';
import '../../graphic_tools.dart';
import '../../app_color_schemes.dart';
import '../../widgets/expandable.dart';
import '../../widgets/integer_field.dart';
import 'skull_king_player_round_state.dart';

class SkullKingPlayerTile extends StatelessWidget {
  final SkullKingPlayerRoundState state;
  final int playerIndex;
  final void Function(SkullKingRoundField, int) onFieldChange;
  final void Function(bool) onRascalFieldChange;
  final SkullKingGameParameters parameters;
  final Map<SkullKingRoundField, _FieldDefinition> _fields = {};

  SkullKingPlayerTile({
    super.key,
    required this.state,
    required this.playerIndex,
    required this.onFieldChange,
    required this.onRascalFieldChange,
    required this.parameters,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);

    _initFields(tr);

    final scheme = Theme.of(context).colorScheme.playerSchemes[state.colorIndex];
    final normalTextStyle = TextStyle(color: computeColorForText(scheme.text), fontSize: 16);
    final boldTextStyle = normalTextStyle.copyWith(fontWeight: FontWeight.bold);

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Ink(
        decoration: BoxDecoration(color: scheme.background, borderRadius: BorderRadius.circular(10)),
        child: ListTile(
          title: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(state.name, style: boldTextStyle),
                  _buildPointsLine(tr, normalTextStyle, boldTextStyle, state.roundScore),
                ],
              ),
              Positioned(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [_buildPointsLine(tr, normalTextStyle, boldTextStyle, state.totalScore)],
                ),
              ),
            ],
          ),
          subtitle: Column(children: _buildContent(context, tr, scheme, normalTextStyle)),
        ),
      ),
    );
  }

  void _initFields(AppLocalizations tr) {
    if (_fields.isEmpty) {
      _fields[SkullKingRoundField.bids] = _FieldDefinition(standardText: tr.skBid, maxValue: 0);
      _fields[SkullKingRoundField.won] = _FieldDefinition(standardText: tr.skTricksWon, maxValue: 0);
      _fields[SkullKingRoundField.pirates] = _FieldDefinition(
        standardText: tr.skPiratesCaptured,
        emojiText: tr.skPiratesCapturedEmoji,
        maxValue: SkullKingGame.getNbPirates(parameters),
      );
      _fields[SkullKingRoundField.skullKing] = _FieldDefinition(
        standardText: tr.skSkullKingCaptured,
        emojiText: tr.skSkullKingCapturedEmoji,
        maxValue: 1,
      );
      _fields[SkullKingRoundField.standard14] = _FieldDefinition(
        standardText: tr.skStandard14s,
        emojiText: tr.skStandard14sEmoji,
        maxValue: SkullKingGame.nbColors,
      );
      _fields[SkullKingRoundField.black14] = _FieldDefinition(
        standardText: tr.skBlack14,
        emojiText: tr.skBlack14Emoji,
        maxValue: 1,
      );
      _fields[SkullKingRoundField.mermaids] = _FieldDefinition(
        standardText: tr.skMermaidsCaptured,
        emojiText: tr.skMermaidsCapturedEmoji,
        maxValue: SkullKingGame.nbMermaids,
      );
      _fields[SkullKingRoundField.loots] = _FieldDefinition(
        standardText: tr.skLootEarned,
        emojiText: tr.skLootEarnedEmoji,
        maxValue: SkullKingGame.nbLoots,
      );
      _fields[SkullKingRoundField.rascalBid] = _FieldDefinition(standardText: tr.skRascalBid, maxValue: 20, step: 10);
      _fields[SkullKingRoundField.adjustment] = _FieldDefinition(
        standardText: tr.skFreeAdjustment,
        minValue: -90,
        maxValue: 90,
        step: 5,
      );
      _fields[SkullKingRoundField.firstMate] = _FieldDefinition(
        standardText: tr.skFirstMateCaptured,
        emojiText: tr.skFirstMateCapturedEmoji,
        maxValue: 1,
      );
      _fields[SkullKingRoundField.expansion7] = _FieldDefinition(
        standardText: tr.skExpansion7sCaptured,
        emojiText: tr.skExpansion7sCapturedEmoji,
        maxValue: SkullKingGame.nbColors,
      );
      _fields[SkullKingRoundField.expansion8] = _FieldDefinition(
        standardText: tr.skExpansion8sCaptured,
        emojiText: tr.skExpansion8sCapturedEmoji,
        maxValue: SkullKingGame.nbColors,
      );
      _fields[SkullKingRoundField.seaMonsters] = _FieldDefinition(
        standardText: tr.skSeaMonstersCaptured,
        emojiText: tr.skSeaMonstersCapturedEmoji,
        maxValue: SkullKingGame.nbSeaMonsters,
      );
    }
  }

  List<Widget> _buildContent(BuildContext context, AppLocalizations tr, PlayerColorScheme scheme, TextStyle textStyle) {
    final List<Widget> result = List.empty(growable: true);

    final round = state.round;
    final initialRound = state.initialRound;
    final oldTextStyle = TextStyle(color: computeDimmedColorForText(scheme.text), fontSize: 16);
    final bonusTextStyle = textStyle.copyWith(color: scheme.base, fontWeight: FontWeight.bold);
    final useEmoji = PrefService.of(context).get<bool>(skEmojiForBonusTypesPrefKey) ?? false;

    if (parameters.rascalScore && parameters.rascalCannonball) {
      result.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: SegmentedButton<bool>(
            style: SegmentedButton.styleFrom(
              backgroundColor: scheme.unselectedButtonBackground,
              foregroundColor: computeColorForText(scheme.unselectedButtonBackground),
              selectedBackgroundColor: scheme.buttonBackground,
              selectedForegroundColor: computeColorForText(scheme.buttonBackground),
            ),
            showSelectedIcon: false,
            segments: [
              ButtonSegment(label: Text(tr.skGrapeshot), value: false),
              ButtonSegment(label: Text(tr.skCannonball), value: true),
            ],
            selected: <bool>{round.cannonball ?? false},
            onSelectionChanged: (selection) {
              onRascalFieldChange(selection.first);
            },
          ),
        ),
      );
    }

    result.add(
      _buildField(
        SkullKingRoundField.bids,
        round,
        initialRound,
        textStyle,
        oldTextStyle,
        scheme,
        useEmoji,
        state.nbCards,
      ),
    );
    result.add(
      _buildField(
        SkullKingRoundField.won,
        round,
        initialRound,
        textStyle,
        oldTextStyle,
        scheme,
        useEmoji,
        state.nbCards,
      ),
    );
    result.add(const SizedBox(height: 8));
    result.add(
      Expandable(
        backgroundColor: scheme.background,
        boxShadow: const [],
        arrowColor: scheme.base,
        firstChild: Text(tr.skBonusPoints, style: bonusTextStyle),
        secondChild: Padding(
          padding: const EdgeInsets.only(left: 4, right: 4, bottom: 6),
          child: Column(
            children: _buildBonusLines(textStyle, oldTextStyle, scheme, useEmoji, round, initialRound, parameters),
          ),
        ),
      ),
    );
    return result;
  }

  Widget _buildPointsLine(AppLocalizations tr, TextStyle normalTextStyle, TextStyle boldTextStyle, int score) {
    return Row(
      children: [
        Text(score.toString(), style: boldTextStyle),
        const SizedBox(width: 4),
        Text(tr.pointsAbbr, style: normalTextStyle),
      ],
    );
  }

  List<Widget> _buildBonusLines(
    TextStyle style,
    TextStyle oldStyle,
    PlayerColorScheme scheme,
    bool useEmoji,
    SkullKingPlayerRound round,
    SkullKingPlayerRound? initialRound,
    SkullKingGameParameters parameters,
  ) {
    List<Widget> result = List<Widget>.empty(growable: true);
    result.add(_buildField(SkullKingRoundField.pirates, round, initialRound, style, oldStyle, scheme, useEmoji, null));
    result.add(
      _buildField(SkullKingRoundField.skullKing, round, initialRound, style, oldStyle, scheme, useEmoji, null),
    );
    if (parameters.rules == SkullKingRules.since2021) {
      result.add(
        _buildField(SkullKingRoundField.standard14, round, initialRound, style, oldStyle, scheme, useEmoji, null),
      );
      result.add(
        _buildField(SkullKingRoundField.black14, round, initialRound, style, oldStyle, scheme, useEmoji, null),
      );
      result.add(
        _buildField(SkullKingRoundField.mermaids, round, initialRound, style, oldStyle, scheme, useEmoji, null),
      );
      if (parameters.expansionPack2025) {
        result.add(
          _buildField(SkullKingRoundField.expansion7, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
        result.add(
          _buildField(SkullKingRoundField.expansion8, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
        result.add(
          _buildField(SkullKingRoundField.firstMate, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
        result.add(
          _buildField(SkullKingRoundField.seaMonsters, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
      }
      if (parameters.lootCardsPresent) {
        result.add(
          _buildField(SkullKingRoundField.loots, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
      }
      if (parameters.advancedPirateAbilitiesEnabled) {
        result.add(
          _buildField(SkullKingRoundField.rascalBid, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
      }
      if (parameters.freeAdjustmentEnabled) {
        result.add(
          _buildField(SkullKingRoundField.adjustment, round, initialRound, style, oldStyle, scheme, useEmoji, null),
        );
      }
    }
    return result;
  }

  IntegerField _buildField(
    SkullKingRoundField field,
    SkullKingPlayerRound round,
    SkullKingPlayerRound? initialRound,
    TextStyle style,
    TextStyle oldStyle,
    PlayerColorScheme scheme,
    bool useEmoji,
    int? maxValue,
  ) {
    _FieldDefinition def = _fields[field]!;
    return IntegerField(
      text: useEmoji ? def.emojiText ?? def.standardText : def.standardText,
      value: round.getValue(field),
      oldValue: initialRound?.getValue(field),
      style: style,
      oldValueStyle: oldStyle,
      buttonBackground: scheme.buttonBackground,
      minValue: def.minValue,
      maxValue: maxValue ?? def.maxValue,
      step: def.step,
      onChange: (int newValue) {
        onFieldChange(field, newValue);
      },
    );
  }
}

class _FieldDefinition {
  final String standardText;
  final String? emojiText;
  final int minValue;
  final int maxValue;
  final int step;

  _FieldDefinition({
    required this.standardText,
    this.emojiText,
    this.minValue = 0,
    required this.maxValue,
    this.step = 1,
  });
}
