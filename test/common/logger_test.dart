import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/common/logger.dart';

/// Runs [body], and returns what it printed
List<String> capturePrint(void Function() body) {
  final printed = <String>[];
  runZoned(
    body,
    zoneSpecification: ZoneSpecification(print: (self, parent, zone, line) => printed.add(line)),
  );
  return printed;
}

void main() {
  test('an enabled logger writes in the console and keeps an history', () {
    final logger = createTalker(enabled: true);

    final printed = capturePrint(() {
      logger.debug("Add player John to database.");
      logger.error("Unable to save", StateError("disk full"));
    });

    expect(printed.join('\n'), contains('Add player John to database.'));
    expect(logger.history, hasLength(2));
  });

  test('a disabled logger writes nothing and keeps nothing', () {
    final logger = createTalker(enabled: false);

    final printed = capturePrint(() {
      logger.debug("Add player John to database.");
      logger.warning("Unknown favorite game 42 ignored.");
      logger.error("Unable to save", StateError("disk full"));
      logger.handle(StateError("not caught"), StackTrace.current, "Unexpected error");
    });

    expect(printed, isEmpty);
    expect(logger.history, isEmpty);
  });

  test('the logger of the application is enabled outside of the release builds', () {
    // The tests are not a release build: the logs stay available for the development
    expect(talker.settings.enabled, isTrue);
  });
}
