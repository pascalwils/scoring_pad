# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.2.0] - 2026-12-13

### Added

- Android: a version without the Impeller rendering engine can be built, for the devices that display badly with it.

### Changed

- The application is built with Flutter 3.50.2.

### Fixed

- Games history: the message that offers to undo a deletion goes away after a few seconds.
- The presentation of the application is readable with the dark theme.
- Web: the scoreboard can be shared, or is downloaded when the browser cannot share it.
- Web: the error report, which cannot be recorded in a browser, is not shown anymore. The errors stay in the console.
- Web: the icons of the application, instead of the default ones of Flutter.

## [2.1.0] - 2026-12-09

### Added

- Error report: in release builds, unhandled errors are recorded in a local file (nothing is sent automatically). The about screen shares or deletes it, and the application offers to send it by email at the next start after an error.

### Changed

- The Android release build is shrunk and obfuscated (R8).
- The application icon is generated for Android and macOS from a single image.

## [2.0.0] - 2026-12-06

### Added

- Skull King: scoreboard, round and end screens, with the rules since 2021 and the initial rules.
- Skull King: the 2025 expansion pack (first mate, 7s, 8s, sea monsters and the seventh pirate).
- Skull King: choice of the maximum number of cards dealt with more than six players.
- Skull King: free adjustment of the score of a player.
- Twenty colors for the players, easy to tell apart in the light and in the dark themes.
- Tied winners are all named on the end screens.
- Games history: open, resume and delete games, with undo.
- Hilo and Take5 games.
- The time of the games follows the 12 or 24 hour clock of the system.
- The name of the application is translated on Android.

### Changed

- The texts of the players are always readable, and their dark tiles are lighter.
- The interface is built with `material_ui`.
- A single logger, disabled in the release builds.

### Fixed

- The flow of the standard games: scores kept between the rounds, end of the game saved in the history and the statistics.
- Renaming a player now renames it in the games history.
- Player names are trimmed, and `__` is reserved.
- Confirmation dialog of a new game, with its message.
- No more crash on an unknown address, an empty graph, a corrupted game or a missing file of rules.
- The release builds of Android are signed with the release key.

## [1.1.1] - 2023-03-05