import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:talker/talker.dart';

/// The errors are recorded in a file: not in a browser, which has none. There, the report is not offered, and the errors
/// are left to the console of the browser.
const errorReportingSupported = !kIsWeb;

/// The errors that happened in a release build, kept in a file of the device.
///
/// Nothing is sent: there is no network access. The user can share the report to tell about a problem.
/// Only the errors are written (never the other logs, that contain names of players), with their stack trace.
class ErrorLog {
  /// [locateFile] gives the file of the log: it is called when the log is used, not when it is created.
  ErrorLog(this._locateFile, {this.maxLength = defaultMaxLength, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  /// Log in the files of the application
  factory ErrorLog.inApplicationSupport() => ErrorLog(() async {
    final directory = await getApplicationSupportDirectory();
    await directory.create(recursive: true);
    return File('${directory.path}/errors.log');
  });

  static const defaultMaxLength = 100 * 1024;

  /// Maximum number of lines of the stack trace of an error
  static const maxStackLines = 40;

  static const _entryMarker = '--- ';

  final Future<File> Function() _locateFile;
  final DateTime Function() _clock;

  /// Number of characters from which the oldest errors are removed
  final int maxLength;

  // The writes follow each other: two errors that happen together must not be mixed
  Future<void> _pending = Future.value();

  /// Adds an error to the log. It never fails: reporting an error must not cause another one.
  Future<void> record(String source, Object? error, StackTrace? stackTrace, {String? message}) {
    final entry = _format(source, error, stackTrace, message);
    return _pending = _pending.then((_) => _append(entry)).catchError((Object _) {});
  }

  String _format(String source, Object? error, StackTrace? stackTrace, String? message) {
    final buffer = StringBuffer('$_entryMarker${_clock().toUtc().toIso8601String()} [$source]\n');
    if (message != null && message.isNotEmpty) {
      buffer.writeln(message);
    }
    if (error != null) {
      buffer.writeln('${error.runtimeType}: $error');
    }
    if (stackTrace != null) {
      final lines = stackTrace.toString().trimRight().split('\n');
      buffer.writeln(lines.take(maxStackLines).join('\n'));
      if (lines.length > maxStackLines) {
        buffer.writeln('... ${lines.length - maxStackLines} more lines');
      }
    }
    return buffer.toString();
  }

  Future<void> _append(String entry) async {
    final file = await _locateFile();
    await file.writeAsString(entry, mode: FileMode.append, flush: true);
    if (await file.length() > maxLength) {
      await _removeOldestEntries(file);
    }
  }

  /// Keeps the most recent half of the log, from the beginning of an entry
  Future<void> _removeOldestEntries(File file) async {
    final content = await file.readAsString();
    final start = content.indexOf('\n$_entryMarker', content.length - maxLength ~/ 2);
    await file.writeAsString(start < 0 ? '' : content.substring(start + 1), flush: true);
  }

  /// The content of the log, empty when nothing was recorded or when it cannot be read
  Future<String> read() async {
    await _pending;
    try {
      final file = await _locateFile();
      return await file.exists() ? await file.readAsString() : '';
    } catch (_) {
      return '';
    }
  }

  /// Number of errors in the log
  Future<int> count() async => (await read()).split('\n').where((it) => it.startsWith(_entryMarker)).length;

  /// When the most recent error was recorded, null when there is none
  Future<DateTime?> lastRecordedAt() async {
    final headers = (await read()).split('\n').where((it) => it.startsWith(_entryMarker));
    // A header is "--- <time> [<source>]"
    return headers.isEmpty ? null : DateTime.tryParse(headers.last.substring(_entryMarker.length).split(' ').first);
  }

  /// Empties the log. It never fails either.
  Future<void> clear() async {
    await _pending;
    try {
      final file = await _locateFile();
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Nothing more can be done
    }
  }
}

/// Writes the errors that the logger handles (the level error and the level critical) in an [ErrorLog]
class ErrorLogObserver extends TalkerObserver {
  const ErrorLogObserver(this._log);

  final ErrorLog _log;

  @override
  void onError(TalkerError err) => _log.record('logged', err.error, err.stackTrace, message: err.message);

  @override
  void onException(TalkerException err) => _log.record('logged', err.exception, err.stackTrace, message: err.message);

  @override
  void onLog(TalkerData log) {
    if (log.logLevel == LogLevel.error || log.logLevel == LogLevel.critical) {
      _log.record('logged', log.exception ?? log.error, log.stackTrace, message: log.message);
    }
  }
}

/// Records the errors that nobody catches: those of the framework (building, layout, painting, gestures...) and those
/// of the asynchronous code. The framework still reports them as before.
void installErrorReporting(ErrorLog log) {
  final reportToFramework = FlutterError.onError;
  FlutterError.onError = (details) {
    reportToFramework?.call(details);
    unawaited(log.record('flutter', details.exception, details.stack, message: details.context?.toDescription()));
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    unawaited(log.record('platform', error, stack));
    return true;
  };
}
