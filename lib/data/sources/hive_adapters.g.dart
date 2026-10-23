// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class PlayerAdapter extends TypeAdapter<Player> {
  @override
  final typeId = 0;

  @override
  Player read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Player(name: fields[2] as String);
  }

  @override
  void write(BinaryWriter writer, Player obj) {
    writer
      ..writeByte(1)
      ..writeByte(2)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GameStateAdapter extends TypeAdapter<GameState> {
  @override
  final typeId = 1;

  @override
  GameState read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GameState(
      gameType: fields[6] as GameType?,
      players: (fields[7] as List).cast<GamePlayer>(),
      game: fields[8] as Game?,
    );
  }

  @override
  void write(BinaryWriter writer, GameState obj) {
    writer
      ..writeByte(3)
      ..writeByte(6)
      ..write(obj.gameType)
      ..writeByte(7)
      ..write(obj.players)
      ..writeByte(8)
      ..write(obj.game);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameStateAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GamePlayerAdapter extends TypeAdapter<GamePlayer> {
  @override
  final typeId = 2;

  @override
  GamePlayer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GamePlayer(
      name: fields[4] as String,
      colorIndex: (fields[5] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, GamePlayer obj) {
    writer
      ..writeByte(2)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.colorIndex);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GamePlayerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GameTypeAdapter extends TypeAdapter<GameType> {
  @override
  final typeId = 3;

  @override
  GameType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GameType.papayoo;
      case 1:
        return GameType.prophecy;
      case 2:
        return GameType.take5;
      case 3:
        return GameType.skullking;
      case 4:
        return GameType.free;
      case 5:
        return GameType.hilo;
      default:
        return GameType.papayoo;
    }
  }

  @override
  void write(BinaryWriter writer, GameType obj) {
    switch (obj) {
      case GameType.papayoo:
        writer.writeByte(0);
      case GameType.prophecy:
        writer.writeByte(1);
      case GameType.take5:
        writer.writeByte(2);
      case GameType.skullking:
        writer.writeByte(3);
      case GameType.free:
        writer.writeByte(4);
      case GameType.hilo:
        writer.writeByte(5);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StandardGameAdapter extends TypeAdapter<StandardGame> {
  @override
  final typeId = 4;

  @override
  StandardGame read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StandardGame(
      type: fields[7] as GameType,
      players: (fields[8] as List).cast<GamePlayer>(),
      currentRound: (fields[9] as num).toInt(),
      finished: fields[10] as bool,
      startTime: fields[11] as DateTime,
      parameters: fields[12] as StandardGameParameters,
      rounds: (fields[13] as List).map((e) => (e as List).cast<int>()).toList(),
    );
  }

  @override
  void write(BinaryWriter writer, StandardGame obj) {
    writer
      ..writeByte(7)
      ..writeByte(7)
      ..write(obj.type)
      ..writeByte(8)
      ..write(obj.players)
      ..writeByte(9)
      ..write(obj.currentRound)
      ..writeByte(10)
      ..write(obj.finished)
      ..writeByte(11)
      ..write(obj.startTime)
      ..writeByte(12)
      ..write(obj.parameters)
      ..writeByte(13)
      ..write(obj.rounds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StandardGameAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StandardGameParametersAdapter
    extends TypeAdapter<StandardGameParameters> {
  @override
  final typeId = 5;

  @override
  StandardGameParameters read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StandardGameParameters(
      highScoreWins: fields[6] == null ? true : fields[6] as bool,
      roundScoreDefined: fields[7] == null ? false : fields[7] as bool,
      roundScore: fields[8] == null ? 0 : (fields[8] as num).toInt(),
      authorizedNegativeScore: fields[9] == null ? false : fields[9] as bool,
      endScoreDefined: fields[10] == null ? false : fields[10] as bool,
      endScore: fields[11] == null ? 0 : (fields[11] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, StandardGameParameters obj) {
    writer
      ..writeByte(6)
      ..writeByte(6)
      ..write(obj.highScoreWins)
      ..writeByte(7)
      ..write(obj.roundScoreDefined)
      ..writeByte(8)
      ..write(obj.roundScore)
      ..writeByte(9)
      ..write(obj.authorizedNegativeScore)
      ..writeByte(10)
      ..write(obj.endScoreDefined)
      ..writeByte(11)
      ..write(obj.endScore);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StandardGameParametersAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingGameAdapter extends TypeAdapter<SkullKingGame> {
  @override
  final typeId = 6;

  @override
  SkullKingGame read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkullKingGame(
      players: (fields[0] as List).cast<GamePlayer>(),
      currentRound: (fields[1] as num).toInt(),
      finished: fields[2] as bool,
      startTime: fields[3] as DateTime,
      parameters: fields[4] as SkullKingGameParameters,
      playerGames: (fields[5] as List).cast<SkullKingPlayerGame>(),
    );
  }

  @override
  void write(BinaryWriter writer, SkullKingGame obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.players)
      ..writeByte(1)
      ..write(obj.currentRound)
      ..writeByte(2)
      ..write(obj.finished)
      ..writeByte(3)
      ..write(obj.startTime)
      ..writeByte(4)
      ..write(obj.parameters)
      ..writeByte(5)
      ..write(obj.playerGames);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingGameAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingPlayerGameAdapter extends TypeAdapter<SkullKingPlayerGame> {
  @override
  final typeId = 7;

  @override
  SkullKingPlayerGame read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkullKingPlayerGame(
      rounds: (fields[0] as List).cast<SkullKingPlayerRound>(),
    );
  }

  @override
  void write(BinaryWriter writer, SkullKingPlayerGame obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.rounds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingPlayerGameAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingPlayerRoundAdapter extends TypeAdapter<SkullKingPlayerRound> {
  @override
  final typeId = 8;

  @override
  SkullKingPlayerRound read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkullKingPlayerRound(
      fields: fields[0] == null
          ? {}
          : (fields[0] as Map).cast<SkullKingRoundField, int>(),
      cannonball: fields[1] == null ? null : fields[1] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, SkullKingPlayerRound obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.fields)
      ..writeByte(1)
      ..write(obj.cannonball);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingPlayerRoundAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingRoundFieldAdapter extends TypeAdapter<SkullKingRoundField> {
  @override
  final typeId = 9;

  @override
  SkullKingRoundField read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SkullKingRoundField.bids;
      case 1:
        return SkullKingRoundField.won;
      case 2:
        return SkullKingRoundField.standard14;
      case 3:
        return SkullKingRoundField.black14;
      case 4:
        return SkullKingRoundField.mermaids;
      case 5:
        return SkullKingRoundField.pirates;
      case 6:
        return SkullKingRoundField.skullKing;
      case 7:
        return SkullKingRoundField.loots;
      case 8:
        return SkullKingRoundField.rascalBid;
      case 9:
        return SkullKingRoundField.bonuses;
      default:
        return SkullKingRoundField.bids;
    }
  }

  @override
  void write(BinaryWriter writer, SkullKingRoundField obj) {
    switch (obj) {
      case SkullKingRoundField.bids:
        writer.writeByte(0);
      case SkullKingRoundField.won:
        writer.writeByte(1);
      case SkullKingRoundField.standard14:
        writer.writeByte(2);
      case SkullKingRoundField.black14:
        writer.writeByte(3);
      case SkullKingRoundField.mermaids:
        writer.writeByte(4);
      case SkullKingRoundField.pirates:
        writer.writeByte(5);
      case SkullKingRoundField.skullKing:
        writer.writeByte(6);
      case SkullKingRoundField.loots:
        writer.writeByte(7);
      case SkullKingRoundField.rascalBid:
        writer.writeByte(8);
      case SkullKingRoundField.bonuses:
        writer.writeByte(9);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingRoundFieldAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingGameModeAdapter extends TypeAdapter<SkullKingGameMode> {
  @override
  final typeId = 10;

  @override
  SkullKingGameMode read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SkullKingGameMode.regular;
      case 1:
        return SkullKingGameMode.evenKeeled;
      case 2:
        return SkullKingGameMode.skipToTheBrawl;
      case 3:
        return SkullKingGameMode.swiftNSalty;
      case 4:
        return SkullKingGameMode.broadsideBarrage;
      case 5:
        return SkullKingGameMode.whirlpool;
      default:
        return SkullKingGameMode.regular;
    }
  }

  @override
  void write(BinaryWriter writer, SkullKingGameMode obj) {
    switch (obj) {
      case SkullKingGameMode.regular:
        writer.writeByte(0);
      case SkullKingGameMode.evenKeeled:
        writer.writeByte(1);
      case SkullKingGameMode.skipToTheBrawl:
        writer.writeByte(2);
      case SkullKingGameMode.swiftNSalty:
        writer.writeByte(3);
      case SkullKingGameMode.broadsideBarrage:
        writer.writeByte(4);
      case SkullKingGameMode.whirlpool:
        writer.writeByte(5);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingGameModeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingGameParametersAdapter
    extends TypeAdapter<SkullKingGameParameters> {
  @override
  final typeId = 11;

  @override
  SkullKingGameParameters read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkullKingGameParameters(
      mode: fields[0] == null
          ? SkullKingGameMode.regular
          : fields[0] as SkullKingGameMode,
      rules: fields[1] == null
          ? SkullKingRules.initial
          : fields[1] as SkullKingRules,
      lootCardsPresent: fields[2] == null ? false : fields[2] as bool,
      advancedPirateAbilitiesEnabled: fields[3] == null
          ? false
          : fields[3] as bool,
      additionalBonusesEnabled: fields[4] == null ? false : fields[4] as bool,
      rascalScore: fields[5] == null ? false : fields[5] as bool,
      rascalCannonball: fields[6] == null ? false : fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SkullKingGameParameters obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.mode)
      ..writeByte(1)
      ..write(obj.rules)
      ..writeByte(2)
      ..write(obj.lootCardsPresent)
      ..writeByte(3)
      ..write(obj.advancedPirateAbilitiesEnabled)
      ..writeByte(4)
      ..write(obj.additionalBonusesEnabled)
      ..writeByte(5)
      ..write(obj.rascalScore)
      ..writeByte(6)
      ..write(obj.rascalCannonball);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingGameParametersAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkullKingRulesAdapter extends TypeAdapter<SkullKingRules> {
  @override
  final typeId = 12;

  @override
  SkullKingRules read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SkullKingRules.initial;
      case 1:
        return SkullKingRules.since2021;
      default:
        return SkullKingRules.initial;
    }
  }

  @override
  void write(BinaryWriter writer, SkullKingRules obj) {
    switch (obj) {
      case SkullKingRules.initial:
        writer.writeByte(0);
      case SkullKingRules.since2021:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkullKingRulesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
