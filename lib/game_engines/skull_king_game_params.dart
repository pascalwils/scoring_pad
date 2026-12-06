import 'game_params.dart';

/// The parameters of a new Skull King game: the players and the number of cards dealt to each player at most
class SkullKingGameParams extends GameParams {
  /// Number of cards dealt to each player at most, null to take the one that is proposed.
  /// It only applies when it can be chosen (see SkullKingGame.canChooseMaxNbCards).
  final int? maxNbCards;

  const SkullKingGameParams({required super.players, this.maxNbCards});
}
