import 'package:material_ui/material_ui.dart';

import '../data/models/game_player.dart';
import '../game_engines/game_params.dart';

/// Asks what is to be chosen for a game once its [players] are selected.
///
/// Returns the parameters of the game: only the players if there is nothing to ask for them, or what the game needs in
/// more (a subclass of [GameParams]). Returns null if the person gives up: the game must not be started then.
typedef GameParamsAsker = Future<GameParams?> Function(BuildContext context, List<GamePlayer> players);
