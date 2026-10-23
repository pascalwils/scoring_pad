import '../../data/models/player.dart';

enum PlayerNameError { empty, tooLong, duplicate }

class InvalidPlayerNameException implements Exception {
  final PlayerNameError error;
  const InvalidPlayerNameException(this.error);
}

class PlayerNotFoundException implements Exception {
  final String id;
  const PlayerNotFoundException(this.id);
}

class PlayerNameRules {
  static const maxLength = 30;

  static PlayerNameError? validate(String name, Iterable<Player> existing) {
    if (name.isEmpty) {
      return PlayerNameError.empty;
    }
    if (name.length > maxLength) {
      return PlayerNameError.tooLong;
    }
    final key = name.toLowerCase();
    if (existing.any((p) => p.name.toLowerCase() == key)) {
      return PlayerNameError.duplicate;
    }
    return null;
  }
}
