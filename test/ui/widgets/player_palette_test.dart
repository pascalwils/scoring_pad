import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/ui/widgets/player_palette.dart';

void main() {
  test('the add button comes first', () {
    final palette = PlayerPalette.fromItems([const Player(name: "John")], (_) {});
    expect(palette.items.map((p) => p.name), [PlayerPalette.addButtonKey, "John"]);
  });

  test('a stored player with the reserved name does not clash with the add button', () {
    final palette = PlayerPalette.fromItems([const Player(name: "__"), const Player(name: "John")], (_) {});
    expect(palette.items.map((p) => p.name), [PlayerPalette.addButtonKey, "John"]);
  });
}
