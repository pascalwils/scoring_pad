// shared_preferences is only used to give the preferences a store in the tests
// ignore_for_file: depend_on_referenced_packages
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/l10n/app_localizations_en.dart';
import 'package:scoring_pad/settings/graph_curve_shape.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/ui/app_color_schemes.dart';
import 'package:scoring_pad/ui/widgets/score_graph_widget.dart';
import 'package:scoring_pad/ui/widgets/score_widget_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

PlayerScore _player(String name, List<int> scores) => PlayerScore(
  player: GamePlayer(name: name, colorIndex: 0),
  scores: scores,
);

void main() {
  late PrefServiceShared prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await PrefServiceShared.init(defaults: {graphCurveShapePrefKey: GraphCurveShape.curved.name});
  });

  Future<void> pumpGraph(WidgetTester tester, List<PlayerScore> scores) async {
    const scheme = ColorScheme.light();
    await tester.pumpWidget(
      PrefService(
        service: prefs,
        child: MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 300,
              child: ScoreGraphWidget(
                scores: scores,
                translation: AppLocalizationsEn(),
                graphScheme: scheme.graphScheme,
                playerSchemes: scheme.playerSchemes,
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('draws nothing without a player', (tester) async {
    await pumpGraph(tester, []);
    expect(tester.takeException(), isNull);
    expect(find.byType(ScoreGraphWidget), findsOneWidget);
  });

  testWidgets('draws nothing when the players have no score', (tester) async {
    await pumpGraph(tester, [_player('toto', []), _player('titi', [])]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('draws a single point', (tester) async {
    await pumpGraph(tester, [
      _player('toto', [0]),
    ]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('draws scores that are all equal', (tester) async {
    await pumpGraph(tester, [
      _player('toto', [0, 0, 0]),
      _player('titi', [0, 0, 0]),
    ]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('draws the usual scores', (tester) async {
    await pumpGraph(tester, [
      _player('toto', [0, 20, -10]),
      _player('titi', [0, 5, 30]),
    ]);
    expect(tester.takeException(), isNull);
  });
}
