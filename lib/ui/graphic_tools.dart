import 'package:material_ui/material_ui.dart';

import '../data/models/game_type.dart';

/// Luminance from which black text is more readable than white text: both have the same contrast there.
/// (L + 0.05) / 0.05 = 1.05 / (L + 0.05), so L = sqrt(1.05 * 0.05) - 0.05
const _blackTextMinLuminance = 0.179;

/// Black or white, whichever is the most readable on [background]
Color computeColorForText(Color background) {
  return background.computeLuminance() > _blackTextMinLuminance ? Colors.black : Colors.white;
}

Color computeDimmedColorForText(Color background) {
  return background.computeLuminance() > _blackTextMinLuminance ? Colors.black38 : Colors.white38;
}

Color darken(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

  return hslDark.toColor();
}

Color lighten(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));

  return hslLight.toColor();
}

extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

extension GameTypeIcon on GameType {
  Image getIcon() {
    String iconName = switch (this) {
      GameType.papayoo => "papayoo",
      GameType.prophecy => "prophecy",
      GameType.skullking => "skullking",
      GameType.take5 => "take5",
      GameType.hilo => "hilo",
      GameType.free => "free-game",
    };
    return Image.asset("assets/game-icons/$iconName.webp");
  }
}
