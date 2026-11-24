import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/domain/rules/player_name_rules.dart';

void main() {
  const existing = [Player(name: "John"), Player(name: "Jane")];

  test('a valid name', () {
    expect(PlayerNameRules.validate("Jim", existing), isNull);
  });

  test('"__" is reserved, even with spaces around', () {
    expect(PlayerNameRules.validate("__", existing), PlayerNameError.reserved);
    expect(PlayerNameRules.validate("  __ ", existing), PlayerNameError.reserved);
    expect(PlayerNameRules.validate("__", existing, renaming: const Player(name: "John")), PlayerNameError.reserved);
  });

  test('names that only look like the reserved one are valid', () {
    expect(PlayerNameRules.validate("_", existing), isNull);
    expect(PlayerNameRules.validate("___", existing), isNull);
    expect(PlayerNameRules.validate("a__", existing), isNull);
  });

  test('empty, too long and duplicate names', () {
    expect(PlayerNameRules.validate("  ", existing), PlayerNameError.empty);
    expect(PlayerNameRules.validate("x" * (PlayerNameRules.maxLength + 1), existing), PlayerNameError.tooLong);
    expect(PlayerNameRules.validate("jane", existing), PlayerNameError.duplicate);
    expect(PlayerNameRules.validate("jane", existing, renaming: const Player(name: "Jane")), isNull);
  });
}
