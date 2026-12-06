import 'package:material_ui/material_ui.dart';

import 'graphic_tools.dart';

/// The colors of the players, one per player: the free games have up to 20 players.
///
/// They are ordered so that the first ones are the most different from each other: a game with few
/// players uses the colors that are the easiest to tell apart. The distance between two colors
/// (CIEDE2000, 10 is clearly visible side by side) is at least 13 between the first 10, and 9.5
/// between all of them, in the three ways a color is shown: as it is (graph, bullet) and as the
/// background of the tile of a player in the dark and in the light theme.
/// They also keep a text readable (4.5:1) on those backgrounds and a graph line visible (2:1)
/// on both themes. See test/ui/app_color_schemes_test.dart, that checks all of this.
const List<Color> baseColors = [
  Color(0xffe61e1e), // red
  Color(0xff44c19b), // mint
  Color(0xff2c35e8), // indigo
  Color(0xff977a20), // olive
  Color(0xff05a8ff), // sky blue
  Color(0xffff42ff), // magenta
  Color(0xff00b81c), // green
  Color(0xfff6764c), // salmon
  Color(0xffff058f), // pink
  Color(0xff00bdc7), // cyan
  Color(0xffc75a00), // brown
  Color(0xff93b83d), // lime
  Color(0xff71b4d0), // light blue
  Color(0xffc414ff), // violet
  Color(0xff5b76c8), // slate blue
  Color(0xffff8f05), // orange
  Color(0xffff335c), // coral
  Color(0xffc7a900), // mustard
  Color(0xffc8a25b), // sand
  Color(0xff2e8a6a), // pine
];

class PlayerColorScheme {
  final Color base;
  final Color background;
  final Color text;
  final Color buttonBackground;
  final Color unselectedButtonBackground;

  PlayerColorScheme({
    required this.base,
    required this.background,
    required this.text,
    required this.buttonBackground,
    required this.unselectedButtonBackground,
  });

  factory PlayerColorScheme.darken(Color base) {
    return PlayerColorScheme(
      base: base,
      background: darken(base, .3),
      text: computeOnColor(darken(base, .3)),
      buttonBackground: darken(base, .2),
      unselectedButtonBackground: darken(darken(base, .2)),
    );
  }

  factory PlayerColorScheme.lighten(Color base) {
    return PlayerColorScheme(
      base: base,
      background: lighten(base, .3),
      text: computeOnColor(lighten(base, .3)),
      buttonBackground: lighten(base, .2),
      unselectedButtonBackground: lighten(lighten(base, .2)),
    );
  }
}

class GraphColorScheme {
  final Color gridColor;
  final Color borderColor;
  final Color tooltipBackground;

  GraphColorScheme.light()
    : gridColor = Colors.black12,
      borderColor = Colors.black26,
      tooltipBackground = Colors.white.withValues(alpha: 0.8);

  GraphColorScheme.dark()
    : gridColor = Colors.white12,
      borderColor = Colors.white10,
      tooltipBackground = Colors.black.withValues(alpha: 0.8);
}

class DismissibleColorScheme {
  final Color disabledBackground;
  final Color enabledBackground;

  DismissibleColorScheme.light()
    : disabledBackground = Colors.white30,
      enabledBackground = Colors.red;

  DismissibleColorScheme.dark()
    : disabledBackground = Colors.white30,
      enabledBackground = const Color(0xFFFE4A49);
}

int getNbColorsInPalette() => baseColors.length;

extension ColorSchemeExtension on ColorScheme {
  static final List<PlayerColorScheme> _darkPlayerColorSchemes = baseColors
      .map((it) => PlayerColorScheme.darken(it))
      .toList();
  static final List<PlayerColorScheme> _lightPlayerColorSchemes = baseColors
      .map((it) => PlayerColorScheme.lighten(it))
      .toList();
  static final GraphColorScheme _darkGraphColorScheme = GraphColorScheme.dark();
  static final GraphColorScheme _lightGraphColorScheme =
      GraphColorScheme.light();
  static final DismissibleColorScheme _darkDismissibleColorScheme =
      DismissibleColorScheme.dark();
  static final DismissibleColorScheme _lightDismissibleColorScheme =
      DismissibleColorScheme.light();

  List<PlayerColorScheme> get playerSchemes => brightness == Brightness.light
      ? _lightPlayerColorSchemes
      : _darkPlayerColorSchemes;

  GraphColorScheme get graphScheme => brightness == Brightness.light
      ? _lightGraphColorScheme
      : _darkGraphColorScheme;

  DismissibleColorScheme get dismissibleScheme => brightness == Brightness.light
      ? _darkDismissibleColorScheme
      : _lightDismissibleColorScheme;
}
