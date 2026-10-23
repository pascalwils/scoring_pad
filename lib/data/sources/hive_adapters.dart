import 'package:hive_ce/hive_ce.dart';

import '../models/game.dart';
import '../models/player.dart';
import '../models/game_state.dart';
import '../models/game_player.dart';
import '../models/game_type.dart';
import '../models/standard/standard_game.dart';
import '../models/standard/standard_game_parameters.dart';
import '../models/skull_king/skull_king_game.dart';
import '../models/skull_king/skull_king_player_game.dart';
import '../models/skull_king/skull_king_player_round.dart';
import '../models/skull_king/skull_king_round_field.dart';
import '../models/skull_king/skull_king_game_mode.dart';
import '../models/skull_king/skull_king_game_parameters.dart';
import '../models/skull_king/skull_king_rules.dart';

@GenerateAdapters([
  AdapterSpec<Player>(),
  AdapterSpec<GameState>(),
  AdapterSpec<GamePlayer>(),
  AdapterSpec<GameType>(),
  AdapterSpec<StandardGame>(),
  AdapterSpec<StandardGameParameters>(),
  AdapterSpec<SkullKingGame>(),
  AdapterSpec<SkullKingPlayerGame>(),
  AdapterSpec<SkullKingPlayerRound>(),
  AdapterSpec<SkullKingRoundField>(),
  AdapterSpec<SkullKingGameMode>(),
  AdapterSpec<SkullKingGameParameters>(),
  AdapterSpec<SkullKingRules>(),
])
part 'hive_adapters.g.dart';
