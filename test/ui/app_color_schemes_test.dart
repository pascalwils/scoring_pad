import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/common/constants.dart';
import 'package:scoring_pad/game_engines/free_game_engine.dart';
import 'package:scoring_pad/game_engines/hilo_game_engine.dart';
import 'package:scoring_pad/game_engines/papayoo_game_engine.dart';
import 'package:scoring_pad/game_engines/take5_game_engine.dart';
import 'package:scoring_pad/ui/app_color_schemes.dart';
import 'package:scoring_pad/ui/screens/players/players_selection_state_notifier.dart';

import '../helpers/color_distance.dart';

/// Approximately the background of the screens with the default theme
const _darkScreen = Color(0xff141214);
const _lightScreen = Color(0xfffffbfe);

/// The three ways a color of the palette is shown: as it is, and as the background of a tile
Map<String, Color> _appearances(Color base) => {
  'as it is': base,
  'in the dark theme': PlayerColorScheme.darken(base).background,
  'in the light theme': PlayerColorScheme.lighten(base).background,
};

double _closestPair(List<Color> colors, String appearance) {
  var closest = double.infinity;
  for (int i = 0; i < colors.length; i++) {
    for (int j = i + 1; j < colors.length; j++) {
      final distance = colorDistance(_appearances(colors[i])[appearance]!, _appearances(colors[j])[appearance]!);
      if (distance < closest) closest = distance;
    }
  }
  return closest;
}

void main() {
  test('there is a color for every player of every game', () {
    final nbPlayersMax = [
      nbMaxPlayers,
      Take5GameEngine().getPlayerNumberBounds().max,
      PapayooGameEngine().getPlayerNumberBounds().max,
      HiloGameEngine().getPlayerNumberBounds().max,
      FreeGameEngine().getPlayerNumberBounds().max,
    ].reduce((a, b) => a > b ? a : b);

    expect(getNbColorsInPalette(), greaterThanOrEqualTo(nbPlayersMax));
  });

  test('the players of a game with the maximum number of players have different colors', () {
    final notifier = PlayersSelectionStateNotifier();
    for (int i = 0; i < getNbColorsInPalette(); i++) {
      notifier.addPlayer('player $i');
    }

    final indexes = notifier.value.selectedPlayers.map((it) => it.colorIndex).toSet();
    expect(indexes.length, getNbColorsInPalette());
  });

  group('the colors are easy to tell apart', () {
    for (final appearance in _appearances(baseColors.first).keys) {
      test('$appearance, with all the colors', () {
        expect(_closestPair(baseColors, appearance), greaterThanOrEqualTo(7.9));
      });

      test('$appearance, with the colors of a game of 10 players or less', () {
        expect(_closestPair(baseColors.take(10).toList(), appearance), greaterThanOrEqualTo(11.6));
      });

      test('$appearance, with the colors of a game of 5 players or less', () {
        expect(_closestPair(baseColors.take(5).toList(), appearance), greaterThanOrEqualTo(16));
      });
    }
  });

  test('the swipe to delete has the colors of the theme', () {
    final light = ColorScheme.fromSeed(seedColor: Colors.blue);
    final dark = ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark);

    expect(light.dismissibleScheme.enabledBackground, DismissibleColorScheme.light().enabledBackground);
    expect(dark.dismissibleScheme.enabledBackground, DismissibleColorScheme.dark().enabledBackground);
  });

  group('the colors are readable', () {
    for (int i = 0; i < baseColors.length; i++) {
      final base = baseColors[i];

      test('the texts of the color $i are readable, in both themes', () {
        for (final scheme in [PlayerColorScheme.darken(base), PlayerColorScheme.lighten(base)]) {
          expect(contrastRatio(scheme.text, scheme.background), greaterThanOrEqualTo(4.5));
          expect(contrastRatio(scheme.buttonText, scheme.buttonBackground), greaterThanOrEqualTo(4.5));
          expect(
            contrastRatio(scheme.unselectedButtonText, scheme.unselectedButtonBackground),
            greaterThanOrEqualTo(4.5),
          );
        }
      });

      test('the color $i is visible on the screen, in both themes (graph, bullet)', () {
        expect(contrastRatio(base, _darkScreen), greaterThanOrEqualTo(2));
        expect(contrastRatio(base, _lightScreen), greaterThanOrEqualTo(2));
      });

      test('the tile of the color $i stands out from the screen, in both themes', () {
        expect(colorDistance(PlayerColorScheme.darken(base).background, _darkScreen), greaterThanOrEqualTo(7));
        expect(colorDistance(PlayerColorScheme.lighten(base).background, _lightScreen), greaterThanOrEqualTo(7));
      });
    }
  });
}
