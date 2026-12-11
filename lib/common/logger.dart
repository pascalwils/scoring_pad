import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

import 'error_log.dart';

/// Creates a logger.
///
/// A disabled logger writes nothing: no console output (the logs contain names of players, and the console
/// of a device can be read), and nothing kept in memory.
///
/// With an [errorLog], the errors (and only them) are recorded in it, even when the logger is disabled.
Talker createTalker({required bool enabled, ErrorLog? errorLog}) {
  return Talker(
    observer: errorLog == null ? null : ErrorLogObserver(errorLog),
    settings: TalkerSettings(enabled: enabled || errorLog != null, useConsoleLogs: enabled, useHistory: enabled),
  );
}

/// The logger of the application: a single instance, shared by all the code.
/// It is disabled in the release builds, which are the ones that are published: they only keep the errors,
/// in the [errorLog].
final talker = createTalker(
  enabled: !kReleaseMode,
  errorLog: kReleaseMode && errorReportingSupported ? errorLog : null,
);

/// The errors of the release builds, that the user can share to report a problem
final errorLog = ErrorLog.inApplicationSupport();
