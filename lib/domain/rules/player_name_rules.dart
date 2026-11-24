import '../../data/models/player.dart';

enum PlayerNameError { empty, tooLong, duplicate, reserved }

class InvalidPlayerNameException implements Exception {
  final PlayerNameError error;
  const InvalidPlayerNameException(this.error);

  @override
  String toString() => 'InvalidPlayerNameException($error)';
}

class PlayerNotFoundException implements Exception {
  final String id;
  const PlayerNotFoundException(this.id);

  @override
  String toString() => 'PlayerNotFoundException($id)';
}

class PlayerNameRules {
  static const maxLength = 30;

  /// Name that can not be used by a player: the player selection uses it as the key of its "add a player" button
  static const reservedName = "__";

  /// The name as it must be stored: without leading and trailing spaces
  static String normalize(String name) => name.trim();

  /// Validates [name] against the [existing] players (case insensitive).
  ///
  /// When a player is being renamed, pass it as [renaming] so that it does not conflict with itself:
  /// it must be possible to change only the case of a name.
  static PlayerNameError? validate(String name, Iterable<Player> existing, {Player? renaming}) {
    final normalized = normalize(name);
    if (normalized.isEmpty) {
      return PlayerNameError.empty;
    }
    if (normalized.length > maxLength) {
      return PlayerNameError.tooLong;
    }
    if (normalized == reservedName) {
      return PlayerNameError.reserved;
    }
    final key = normalized.toLowerCase();
    if (existing.any((p) => p.name != renaming?.name && p.name.toLowerCase() == key)) {
      return PlayerNameError.duplicate;
    }
    return null;
  }
}
