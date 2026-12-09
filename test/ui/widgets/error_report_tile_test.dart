import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/common/error_log.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/widgets/error_report_tile.dart';

void main() {
  late Directory directory;
  late ErrorLog log;
  late List<(String, String)> shared;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('scoring_pad_error_tile_test');
    log = ErrorLog(() async => File('${directory.path}/errors.log'));
    shared = [];
  });

  tearDown(() => directory.deleteSync(recursive: true));

  /// The files are read for real, with several steps: let the time pass outside of the fake clock of the test and show
  /// the result, until there is nothing left to do
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
      await tester.pump();
    }
    await tester.pumpAndSettle();
  }

  Future<void> pumpTile(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ErrorReportTile(log: log, share: (errors, subject) async => shared.add((errors, subject))),
        ),
      ),
    );
    await settle(tester);
  }

  testWidgets('says that nothing was recorded, and cannot be used', (tester) async {
    await pumpTile(tester);

    expect(find.text('No error recorded'), findsOneWidget);
    expect(find.byIcon(Icons.delete), findsNothing);
    await tester.tap(find.byType(ListTile));
    await tester.pump();
    expect(shared, isEmpty);
  });

  testWidgets('counts the errors and shares them', (tester) async {
    await tester.runAsync(() async {
      await log.record('test', 'first', null);
      await log.record('test', 'second', null);
    });
    await pumpTile(tester);

    expect(find.text('2 errors recorded, tap to share them'), findsOneWidget);

    await tester.tap(find.byType(ListTile));
    await settle(tester);

    expect(shared, hasLength(1));
    expect(shared.single.$1, allOf(contains('first'), contains('second')));
    expect(shared.single.$2, 'Scoring Pad - Error report');
  });

  testWidgets('deletes the errors after a confirmation', (tester) async {
    await tester.runAsync(() => log.record('test', 'first', null));
    await pumpTile(tester);
    expect(find.text('1 error recorded, tap to share it'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    // Not confirmed
    await tester.tap(find.text('No'));
    await tester.pumpAndSettle();
    expect(find.text('1 error recorded, tap to share it'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes'));
    await settle(tester);

    expect(find.text('No error recorded'), findsOneWidget);
    expect(await tester.runAsync(log.read), isEmpty);
  });
}
