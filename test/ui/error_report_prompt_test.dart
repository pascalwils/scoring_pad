// shared_preferences is only used to give the preferences a store in the tests
// ignore_for_file: depend_on_referenced_packages
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/common/error_log.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/settings/pref_keys.dart';
import 'package:scoring_pad/ui/error_report_prompt.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A log that holds its errors in memory
class _FakeErrorLog extends ErrorLog {
  _FakeErrorLog() : super(() async => throw UnimplementedError());

  final entries = <DateTime>[];

  @override
  Future<DateTime?> lastRecordedAt() async => entries.isEmpty ? null : entries.last;

  @override
  Future<String> read() async => entries.map((it) => '--- ${it.toIso8601String()} [test]\nerror\n').join();
}

void main() {
  late _FakeErrorLog log;
  late PrefServiceShared prefs;
  late List<(String, String)> sent;
  late BuildContext context;

  setUp(() async {
    log = _FakeErrorLog();
    sent = [];
    SharedPreferences.setMockInitialValues({});
    prefs = await PrefServiceShared.init(defaults: {errorReportAcknowledgedPrefKey: ''});
  });

  Future<void> offer(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (c) {
            context = c;
            return const Scaffold();
          },
        ),
      ),
    );
    unawaited(
      offerErrorReport(context, log: log, prefs: prefs, send: (errors, subject) async => sent.add((errors, subject))),
    );
    await tester.pumpAndSettle();
  }

  final first = DateTime.utc(2026, 12, 9, 10);
  final second = DateTime.utc(2026, 12, 9, 11);

  testWidgets('nothing is asked when there is no error', (tester) async {
    await offer(tester);

    expect(find.text('A problem was detected'), findsNothing);
  });

  testWidgets('the user is asked about a new error, and the report is sent when it is wanted', (tester) async {
    log.entries.add(first);
    await offer(tester);

    expect(find.text('A problem was detected'), findsOneWidget);
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(sent, hasLength(1));
    expect(sent.single.$1, contains('error'));
    expect(sent.single.$2, 'Scoring Pad - Error report');
    expect(find.text('A problem was detected'), findsNothing);
  });

  testWidgets('the same error is not offered again, whatever the answer', (tester) async {
    log.entries.add(first);
    await offer(tester);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(sent, isEmpty);

    await offer(tester);

    expect(find.text('A problem was detected'), findsNothing);
    expect(sent, isEmpty);
  });

  testWidgets('a more recent error is offered again', (tester) async {
    log.entries.add(first);
    await offer(tester);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();

    log.entries.add(second);
    await offer(tester);

    expect(find.text('A problem was detected'), findsOneWidget);
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(sent, hasLength(1));
    // Both errors are in the report, and none is offered anymore
    expect(sent.single.$1, allOf(contains(first.toIso8601String()), contains(second.toIso8601String())));
    await offer(tester);
    expect(find.text('A problem was detected'), findsNothing);
  });

  testWidgets('the dialog cannot be dismissed without an answer', (tester) async {
    log.entries.add(first);
    await offer(tester);

    await tester.tapAt(const Offset(2, 2));
    await tester.pumpAndSettle();

    expect(find.text('A problem was detected'), findsOneWidget);
  });
}
