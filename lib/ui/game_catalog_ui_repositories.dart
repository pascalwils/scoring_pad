import 'package:material_ui/material_ui.dart';

import '../data/models/game_type.dart';
import 'screens/game_settings/free_game_settings.dart';
import 'screens/game_settings/skull_king_game_settings.dart';
import 'game_params_asker.dart';
import 'screens/skull_king/skull_king_game_params_dialog.dart';
import 'screens/skull_king/skull_king_end_screen.dart';
import 'screens/skull_king/skull_king_round_screen.dart';
import 'screens/standard_game/standard_game_end_screen.dart';
import 'screens/standard_game/standard_game_round_screen.dart';

/// Repository for settings widgets factory associated to game types
final Map<GameType, Widget? Function()> settingsWidgetFactoryRepository = {
  GameType.skullking: () => const SkullkingGameSettings(),
  GameType.free: () => const FreeGameSettings(),
};

/// Repository for the dialogs that ask what is to be chosen for a game once its players are selected, for the games
/// that have something to choose: the others are started straight away with their players only
final Map<GameType, GameParamsAsker> gameParamsAskerRepository = {GameType.skullking: askSkullKingGameParams};

/// Repository for round screen path associated to game types
final Map<GameType, String> roundScreenPathRepository = {
  GameType.free: "/${StandardGameRoundScreen.path}",
  GameType.hilo: "/${StandardGameRoundScreen.path}",
  GameType.papayoo: "/${StandardGameRoundScreen.path}",
  GameType.skullking: "/${SkullKingRoundScreen.path}",
  GameType.take5: "/${StandardGameRoundScreen.path}",
};

/// Repository for end screen path associated to game types
final Map<GameType, String> endScreenPathRepository = {
  GameType.free: "/${StandardGameEndScreen.path}",
  GameType.hilo: "/${StandardGameEndScreen.path}",
  GameType.papayoo: "/${StandardGameEndScreen.path}",
  GameType.skullking: "/${SkullKingEndScreen.path}",
  GameType.take5: "/${StandardGameEndScreen.path}",
};
