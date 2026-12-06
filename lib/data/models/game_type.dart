enum GameType {
  papayoo(73365),
  prophecy(373435),
  take5(432),
  skullking(150145),
  free(-1),
  hilo(285893);

  const GameType(this.id);

  final int id;

  static GameType fromId(int id) {
    return GameType.values.firstWhere((e) => e.id == id);
  }

  /// The game of this identifier, or null when there is none
  static GameType? tryFromId(int? id) => GameType.values.where((e) => e.id == id).firstOrNull;
}
