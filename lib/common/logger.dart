import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

/// Creates a logger.
///
/// A disabled logger writes nothing: no console output (the logs contain names of players, and the console
/// of a device can be read), and nothing kept in memory.
Talker createTalker({required bool enabled}) {
  return Talker(
    settings: TalkerSettings(enabled: enabled, useConsoleLogs: enabled, useHistory: enabled),
  );
}

/// The logger of the application: a single instance, shared by all the code.
/// It is disabled in the release builds, which are the ones that are published.
final talker = createTalker(enabled: !kReleaseMode);
