import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce/src/binary/binary_reader_impl.dart';
import 'package:hive_ce/src/binary/binary_writer_impl.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_mode.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_game_parameters.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_round_field.dart';
import 'package:scoring_pad/data/models/skull_king/skull_king_rules.dart';
import 'package:scoring_pad/data/sources/hive_adapters.dart';
import 'package:scoring_pad/data/sources/hive_registrar.g.dart';

/// The games are stored by index, not by name: renaming a field in the code must keep its index,
/// otherwise the games already saved on the devices are read wrongly.
/// These indexes are the ones of the first published versions, they must never change.
void main() {
  setUpAll(() => Hive.registerAdapters());

  SkullKingRoundField readField(int storedIndex) {
    final reader = BinaryReaderImpl(Uint8List.fromList([storedIndex]), Hive);
    return SkullKingRoundFieldAdapter().read(reader);
  }

  int writeField(SkullKingRoundField field) {
    final writer = BinaryWriterImpl(Hive);
    SkullKingRoundFieldAdapter().write(writer, field);
    return writer.toBytes().single;
  }

  test('the fields of a round are stored with their historical indexes', () {
    const indexes = {
      SkullKingRoundField.bids: 0,
      SkullKingRoundField.won: 1,
      SkullKingRoundField.standard14: 2,
      SkullKingRoundField.black14: 3,
      SkullKingRoundField.mermaids: 4,
      SkullKingRoundField.pirates: 5,
      SkullKingRoundField.skullKing: 6,
      SkullKingRoundField.loots: 7,
      SkullKingRoundField.rascalBid: 8,
      // It was called "bonuses" before
      SkullKingRoundField.adjustment: 9,
      // The 2025 expansion pack
      SkullKingRoundField.expansion7: 10,
      SkullKingRoundField.expansion8: 11,
      SkullKingRoundField.firstMate: 12,
      SkullKingRoundField.seaMonsters: 13,
    };

    for (final entry in indexes.entries) {
      expect(writeField(entry.key), entry.value, reason: '${entry.key} is written');
      expect(readField(entry.value), entry.key, reason: '${entry.key} is read');
    }
    expect(indexes.length, SkullKingRoundField.values.length, reason: 'every field is checked');
  });

  test('the free adjustment of a game saved before the field was renamed is still read', () {
    // What the previous version stored for the field "additionalBonusesEnabled": index 4
    final writer = BinaryWriterImpl(Hive)
      ..writeByte(1) // number of fields
      ..writeByte(4)
      ..write(true);
    final reader = BinaryReaderImpl(writer.toBytes(), Hive);

    final parameters = SkullKingGameParametersAdapter().read(reader);

    expect(parameters.freeAdjustmentEnabled, isTrue);
    // A game saved before the expansion pack existed is played without it
    expect(parameters.expansionPack2025, isFalse);
    // ... and without a limit of the number of cards
    expect(parameters.maxNbCards, SkullKingGameParameters.nbMaxCards);
    expect(parameters.mode, SkullKingGameMode.regular);
    expect(parameters.rules, SkullKingRules.initial);
  });

  test('the parameters of a game are stored with their historical indexes', () {
    final writer = BinaryWriterImpl(Hive);
    SkullKingGameParametersAdapter().write(
      writer,
      const SkullKingGameParameters(
        lootCardsPresent: true,
        advancedPirateAbilitiesEnabled: true,
        freeAdjustmentEnabled: true,
        rascalScore: true,
        rascalCannonball: true,
        expansionPack2025: true,
        maxNbCards: 7,
      ),
    );
    final reader = BinaryReaderImpl(writer.toBytes(), Hive);
    final numOfFields = reader.readByte();
    final fields = {for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read()};

    expect(fields[2], isTrue, reason: 'lootCardsPresent');
    expect(fields[3], isTrue, reason: 'advancedPirateAbilitiesEnabled');
    expect(fields[4], isTrue, reason: 'freeAdjustmentEnabled (additionalBonusesEnabled before)');
    expect(fields[5], isTrue, reason: 'rascalScore');
    expect(fields[6], isTrue, reason: 'rascalCannonball');
    expect(fields[7], isTrue, reason: 'expansionPack2025');
    expect(fields[8], 7, reason: 'maxNbCards');
  });
}
