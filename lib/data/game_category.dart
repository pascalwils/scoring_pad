enum GameCategory {
  dice,
  card,
  board,
  free;

  static GameCategory getFromString(String? value) => values.firstWhere((e) => e.name == value);

  /// The category of this name, or null when there is none
  static GameCategory? tryFromString(String? value) => values.where((e) => e.name == value).firstOrNull;
}
