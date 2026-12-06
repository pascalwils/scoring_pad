import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/data/models/player.dart';
import 'package:scoring_pad/domain/use_cases/compute_player_statistics.dart';
import 'package:scoring_pad/domain/use_cases/rename_player.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/managers/player_manager.dart';
import 'package:scoring_pad/ui/screens/players/player_edition_dialog.dart';

import '../../../helpers/fakes.dart';

void main() {
  late PlayerManager manager;
  Player? result;
  var closed = false;

  setUp(() async {
    final players = FakePlayersRepository();
    final games = FakeGamesRepository();
    for (final name in ["John", "Jane"]) {
      await players.add(Player(name: name));
    }
    manager = PlayerManager(players, ComputePlayerStatistics(games), RenamePlayer(players, games));
    await manager.loadAll.runAsync();
    result = null;
    closed = false;
  });

  Future<void> openDialog(WidgetTester tester, {Player? player}) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await displayPlayerEditionDialog(context, player, manager);
              closed = true;
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  bool isEnabled(WidgetTester tester, String label) => tester
      .widget<ButtonStyleButton>(find.ancestor(of: find.text(label), matching: find.bySubtype<ButtonStyleButton>()))
      .enabled;

  testWidgets('a new player: no error before typing, then the name is validated', (tester) async {
    await openDialog(tester);

    expect(find.text('The name can not be empty.'), findsNothing);
    expect(isEnabled(tester, 'Add'), isFalse);

    await tester.enterText(find.byType(TextFormField), 'jane');
    await tester.pump();
    expect(find.text('This name is already in use.'), findsOneWidget);
    expect(isEnabled(tester, 'Add'), isFalse);

    await tester.enterText(find.byType(TextFormField), '');
    await tester.pump();
    expect(find.text('The name can not be empty.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), ' Bob ');
    await tester.pump();
    expect(isEnabled(tester, 'Add'), isTrue);
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(result, const Player(name: 'Bob'));
  });

  testWidgets('an existing player is updated, and keeps its own name valid', (tester) async {
    await openDialog(tester, player: const Player(name: 'John'));

    expect(find.widgetWithText(TextFormField, 'John'), findsOneWidget);
    expect(find.text('Update'), findsOneWidget);
    expect(isEnabled(tester, 'Update'), isTrue);

    await tester.enterText(find.byType(TextFormField), 'JOHN');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(result, const Player(name: 'JOHN'));
  });

  testWidgets('cancelling gives no player', (tester) async {
    await openDialog(tester);
    await tester.enterText(find.byType(TextFormField), 'Bob');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(closed, isTrue);
    expect(result, isNull);
  });

  testWidgets('the typed name survives a new build of the dialog', (tester) async {
    await openDialog(tester);
    await tester.enterText(find.byType(TextFormField), 'Bob');
    await tester.pump();

    // The whole tree is built again with the new size of the screen
    tester.view.physicalSize = const Size(1500, 2500);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextFormField, 'Bob'), findsOneWidget);
    expect(isEnabled(tester, 'Add'), isTrue);
  });
}
