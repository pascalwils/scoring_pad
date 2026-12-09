import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/common/error_log.dart';
import 'package:scoring_pad/common/logger.dart';

void main() {
  late Directory directory;
  late File file;
  late DateTime now;

  ErrorLog newLog({int maxLength = ErrorLog.defaultMaxLength}) =>
      ErrorLog(() async => file, maxLength: maxLength, clock: () => now);

  setUp(() {
    now = DateTime.utc(2026, 12, 9, 10, 0, 0);
    directory = Directory.systemTemp.createTempSync('scoring_pad_error_log_test');
    file = File('${directory.path}/errors.log');
  });

  tearDown(() => directory.deleteSync(recursive: true));

  group('the log', () {
    test('is empty at first', () async {
      final log = newLog();
      expect(await log.read(), isEmpty);
      expect(await log.count(), 0);
    });

    test('keeps the time, the source, the error and its stack trace', () async {
      final log = newLog();

      await log.record('flutter', StateError('disk full'), StackTrace.fromString('#0 main (file.dart:1:1)'));

      final content = await log.read();
      expect(content, startsWith('--- 2026-12-09T10:00:00.000Z [flutter]\n'));
      expect(content, contains('StateError: Bad state: disk full'));
      expect(content, contains('#0 main (file.dart:1:1)'));
      expect(await log.count(), 1);
    });

    test('keeps the message that describes what happened', () async {
      final log = newLog();
      await log.record('logged', null, null, message: 'Unable to open the game 42');
      expect(await log.read(), contains('Unable to open the game 42'));
    });

    test('keeps the errors in the order they happened, even when they happen together', () async {
      final log = newLog();

      await Future.wait([for (var i = 0; i < 20; i++) log.record('test', 'error $i', null)]);

      final content = await log.read();
      expect(await log.count(), 20);
      final positions = [for (var i = 0; i < 20; i++) content.indexOf('String: error $i\n')];
      expect(positions, everyElement(isNonNegative));
      expect(positions, orderedEquals([...positions]..sort()));
    });

    test('keeps only the first lines of a long stack trace', () async {
      final log = newLog();
      final stack = StackTrace.fromString([for (var i = 0; i < 100; i++) '#$i frame'].join('\n'));

      await log.record('test', 'error', stack);

      final content = await log.read();
      expect(content, contains('#${ErrorLog.maxStackLines - 1} frame'));
      expect(content, isNot(contains('#${ErrorLog.maxStackLines} frame')));
      expect(content, contains('... 60 more lines'));
    });

    test('removes the oldest errors when it is too long', () async {
      final log = newLog(maxLength: 1000);

      for (var i = 0; i < 40; i++) {
        now = now.add(const Duration(minutes: 1));
        await log.record('test', 'error number $i', null);
      }

      final content = await log.read();
      expect(content.length, lessThanOrEqualTo(1000));
      expect(content, startsWith('--- '));
      expect(content, contains('error number 39'));
      expect(content, isNot(contains('error number 0\n')));
      expect(await log.count(), greaterThan(1));
    });

    test('tells when the last error was recorded', () async {
      final log = newLog();
      expect(await log.lastRecordedAt(), isNull);

      await log.record('test', 'first', null);
      now = now.add(const Duration(hours: 2));
      await log.record('test', 'second', StackTrace.fromString('#0 here'));

      expect(await log.lastRecordedAt(), DateTime.utc(2026, 12, 9, 12));
      await log.clear();
      expect(await log.lastRecordedAt(), isNull);
    });

    test('is emptied', () async {
      final log = newLog();
      await log.record('test', 'error', null);

      await log.clear();

      expect(await log.read(), isEmpty);
      expect(file.existsSync(), isFalse);
      // It can be emptied again, and used again
      await log.clear();
      await log.record('test', 'another error', null);
      expect(await log.count(), 1);
    });

    test('never fails: reporting an error must not cause another one', () async {
      final log = ErrorLog(() async => throw const FileSystemException('no space left'));

      await expectLater(log.record('test', 'error', null), completes);
    });

    test('can be read and emptied when the file cannot be reached', () async {
      final log = ErrorLog(() async => throw const FileSystemException('no storage'));

      expect(await log.read(), isEmpty);
      expect(await log.count(), 0);
      await expectLater(log.clear(), completes);
    });

    test('is not broken by a failed write', () async {
      var failing = true;
      final log = ErrorLog(() async => failing ? throw const FileSystemException('no space left') : file);
      await log.record('test', 'lost', null);

      failing = false;
      await log.record('test', 'kept', null);

      expect(await log.read(), contains('kept'));
      expect(await log.count(), 1);
    });
  });

  group('the logger', () {
    test('records the errors of a disabled logger, and nothing else', () async {
      final log = newLog();
      final logger = createTalker(enabled: false, errorLog: log);
      final printed = <String>[];

      runZoned(() {
        logger.debug('Add player John to database.');
        logger.info('Load games list.');
        logger.warning('Unknown favorite game 42 ignored.');
        logger.error('Unable to remove game 42', StateError('disk full'), StackTrace.fromString('#0 remove'));
        logger.critical('Unable to start', StateError('no storage'));
        logger.handle(ArgumentError('not caught'), StackTrace.fromString('#0 handled'), 'Unexpected error');
      }, zoneSpecification: ZoneSpecification(print: (self, parent, zone, line) => printed.add(line)));

      final content = await log.read();
      expect(content, contains('Unable to remove game 42'));
      expect(content, contains('Bad state: disk full'));
      expect(content, contains('#0 remove'));
      expect(content, contains('Unable to start'));
      expect(content, contains('Invalid argument(s): not caught'));
      expect(content, isNot(contains('John')));
      expect(content, isNot(contains('Load games list')));
      expect(content, isNot(contains('Unknown favorite game')));
      expect(await log.count(), 3);
      // Nothing in the console, and nothing kept in memory
      expect(printed, isEmpty);
      expect(logger.history, isEmpty);
    });

    test('records nothing without an error log', () async {
      final logger = createTalker(enabled: false);
      logger.error('Unable to remove game 42', StateError('disk full'));
      expect(logger.history, isEmpty);
    });
  });

  group('the errors that nobody catches', () {
    late FlutterExceptionHandler? previousFlutterHandler;
    late bool Function(Object, StackTrace)? previousPlatformHandler;
    late List<FlutterErrorDetails> reported;

    setUp(() {
      previousFlutterHandler = FlutterError.onError;
      previousPlatformHandler = PlatformDispatcher.instance.onError;
      reported = [];
      // The framework keeps reporting them as before
      FlutterError.onError = reported.add;
    });

    tearDown(() {
      FlutterError.onError = previousFlutterHandler;
      PlatformDispatcher.instance.onError = previousPlatformHandler;
    });

    test('of the framework are recorded, and still reported', () async {
      final log = newLog();
      installErrorReporting(log);

      FlutterError.reportError(
        FlutterErrorDetails(
          exception: StateError('build failed'),
          stack: StackTrace.fromString('#0 build'),
          context: ErrorDescription('while building a widget'),
        ),
      );

      final content = await log.read();
      expect(content, contains('[flutter]'));
      expect(content, contains('while building a widget'));
      expect(content, contains('Bad state: build failed'));
      expect(content, contains('#0 build'));
      expect(reported, hasLength(1));
    });

    test('of the asynchronous code are recorded, and handled', () async {
      final log = newLog();
      installErrorReporting(log);

      final handled = PlatformDispatcher.instance.onError!(StateError('late error'), StackTrace.fromString('#0 late'));

      expect(handled, isTrue);
      final content = await log.read();
      expect(content, contains('[platform]'));
      expect(content, contains('Bad state: late error'));
    });
  });
}
