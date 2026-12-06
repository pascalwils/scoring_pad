import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/standard/standard_game_parameters.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_player_round_state.dart';
import 'package:scoring_pad/ui/screens/standard_game/standard_game_round_ui_mapper.dart';

void main() {
  test('compute game end without max score defined', () async {
    final parameters = StandardGameParameters();
    final result = StandardGameUiMapper.computeGameEnd(parameters, []);
    expect(result, isFalse);
  });

  test('compute game end without reqching max score', () async {
    final parameters = StandardGameParameters(endScoreDefined: true, endScore: 50);
    expect(
      StandardGameUiMapper.computeGameEnd(parameters, [
        StandardGamePlayerRoundState(name: "toto", colorIndex: 0, totalScore: 0, roundScore: 10),
        StandardGamePlayerRoundState(name: "titi", colorIndex: 1, totalScore: 20, roundScore: 15),
      ]),
      isFalse,
    );
  });

  test('compute game end', () async {
    final parameters = StandardGameParameters(endScoreDefined: true, endScore: 50);
    expect(
      StandardGameUiMapper.computeGameEnd(parameters, [
        StandardGamePlayerRoundState(name: "toto", colorIndex: 0, totalScore: 0, roundScore: 10),
        StandardGamePlayerRoundState(name: "titi", colorIndex: 1, totalScore: 20, roundScore: 30),
      ]),
      isTrue,
    );
  });
}
