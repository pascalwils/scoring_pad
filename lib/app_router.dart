import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'data/game_category.dart';
import 'data/models/game_type.dart';
import 'ui/screens/game_settings/game_settings_screen.dart';
import 'ui/screens/games_list_screen.dart';
import 'ui/screens/main_screen.dart';
import 'ui/screens/select_new_game_screen.dart';
import 'ui/screens/favorite_games_screen.dart';
import 'ui/screens/games_by_category_screen.dart';
import 'ui/screens/game_start_screen.dart';
import 'ui/screens/players/player_details_screen.dart';
import 'ui/screens/players/players_list_screen.dart';
import 'ui/screens/players/players_selection_screen.dart';
import 'ui/screens/rules_screen.dart';
import 'ui/screens/skull_king/skull_king_round_screen.dart';
import 'ui/screens/skull_king/skull_king_round_edit_screen.dart';
import 'ui/screens/skull_king/skull_king_end_screen.dart';
import 'ui/screens/standard_game/standard_game_round_screen.dart';
import 'ui/screens/standard_game/standard_game_round_edit_screen.dart';
import 'ui/screens/standard_game/standard_game_end_screen.dart';
import 'ui/screens/settings_screen.dart';
import 'ui/screens/about_screen.dart';
import 'ui/screens/readme_screen.dart';

import 'common/logger.dart';

class AppRouter {
  // all the route paths. So that we can access them easily across the app
  static const root = '/';

  static final GoRouter _router = GoRouter(
    initialLocation: root,
    // An unknown address (a malformed deep link, for instance) leads to the main screen
    onException: (context, state, router) {
      talker.warning("Unknown location ${state.uri}, going back to the main screen.");
      router.go(root);
    },
    routes: [
      GoRoute(
        path: root,
        pageBuilder: _createBuilder(const MainScreen()),
        routes: [
          createGameSelectionScreenRoute(),
          createGameStartScreenRoute(),
          createSkullKingRoundScreenRoute(),
          GoRoute(
            path: SkullKingEndScreen.path,
            pageBuilder: (context, state) {
              return CustomTransitionPage<void>(
                key: state.pageKey,
                child: SkullKingEndScreen(),
                transitionsBuilder: (_, animation, _, child) => SlideTransition(
                  position: animation.drive(
                    Tween<Offset>(
                      begin: const Offset(1.0, 0),
                      end: Offset.zero,
                    ).chain(CurveTween(curve: Curves.easeIn)),
                  ),
                  child: child,
                ),
              );
            },
          ),
          createStandardGameRoundScreenRoute(),
          GoRoute(
            path: StandardGameEndScreen.path,
            pageBuilder: (context, state) {
              return CustomTransitionPage<void>(
                key: state.pageKey,
                child: StandardGameEndScreen(),
                transitionsBuilder: (_, animation, _, child) => SlideTransition(
                  position: animation.drive(
                    Tween<Offset>(
                      begin: const Offset(1.0, 0),
                      end: Offset.zero,
                    ).chain(CurveTween(curve: Curves.easeIn)),
                  ),
                  child: child,
                ),
              );
            },
          ),
          GoRoute(
            path: PlayersListScreen.path,
            pageBuilder: _createBuilder(const PlayersListScreen()),
            routes: [
              GoRoute(
                path: "${PlayerDetailsScreen.path}/:player",
                pageBuilder: (context, state) => NoTransitionPage<void>(
                  key: state.pageKey,
                  child: PlayerDetailsScreen(playerName: state.pathParameters["player"]!),
                ),
              ),
            ],
          ),
          GoRoute(path: GamesListScreen.path, pageBuilder: _createBuilder(const GamesListScreen())),
          GoRoute(path: SettingsScreen.path, pageBuilder: _createBuilder(const SettingsScreen())),
          GoRoute(
            path: AboutScreen.path,
            pageBuilder: _createBuilder(const AboutScreen()),
            routes: [GoRoute(path: ReadmeScreen.path, pageBuilder: _createBuilder(const ReadmeScreen()))],
          ),
        ],
      ),
    ],
  );

  static GoRoute createGameSelectionScreenRoute() {
    return GoRoute(
      path: SelectNewGameScreen.path,
      pageBuilder: _createBuilder(const SelectNewGameScreen()),
      routes: [
        GoRoute(path: FavoriteGamesScreen.path, pageBuilder: _createBuilder(const FavoriteGamesScreen())),
        GoRoute(
          path: '${GamesByCategoryScreen.path}/:category',
          redirect: redirectIfInvalid,
          pageBuilder: (context, state) => NoTransitionPage<void>(
            key: state.pageKey,
            child: GamesByCategoryScreen(category: GameCategory.getFromString(state.pathParameters["category"])),
          ),
        ),
      ],
    );
  }

  static GoRoute createGameStartScreenRoute() {
    return GoRoute(
      path: '${GameStartScreen.path}/:gameType',
      redirect: redirectIfInvalid,
      pageBuilder: (context, state) {
        final gameType = GameType.fromId(int.parse(state.pathParameters["gameType"]!));
        talker.debug("Going to start screen for $gameType");
        return NoTransitionPage<void>(
          key: state.pageKey,
          child: GameStartScreen(gameType: gameType),
        );
      },
      routes: [
        GoRoute(
          path: '${PlayersSelectionScreen.path}/:nbMin/:nbMax',
          redirect: redirectIfInvalid,
          pageBuilder: (context, state) {
            final gameType = GameType.fromId(int.parse(state.pathParameters["gameType"]!));
            final nbMin = int.parse(state.pathParameters["nbMin"]!);
            final nbMax = int.parse(state.pathParameters["nbMax"]!);
            talker.debug("Going to player selection screen with [$nbMin,$nbMax]");
            return NoTransitionPage<void>(
              key: state.pageKey,
              child: PlayersSelectionScreen(gameType: gameType, minPlayers: nbMin, maxPlayers: nbMax),
            );
          },
        ),
        GoRoute(
          path: GameSettingsScreen.path,
          pageBuilder: (context, state) {
            final gameType = GameType.fromId(int.parse(state.pathParameters["gameType"]!));
            return NoTransitionPage<void>(
              key: state.pageKey,
              child: GameSettingsScreen(gameType: gameType),
            );
          },
        ),
        GoRoute(
          path: RulesScreen.path,
          pageBuilder: (context, state) {
            final gameType = GameType.fromId(int.parse(state.pathParameters["gameType"]!));
            return NoTransitionPage<void>(
              key: state.pageKey,
              child: RulesScreen(gameType: gameType),
            );
          },
        ),
      ],
    );
  }

  static GoRoute createSkullKingRoundScreenRoute() {
    return GoRoute(
      path: SkullKingRoundScreen.path,
      pageBuilder: _createBuilder(const SkullKingRoundScreen()),
      routes: [
        GoRoute(
          path: '${SkullKingRoundEditScreen.path}/:roundIndex',
          redirect: redirectIfInvalid,
          pageBuilder: (context, state) {
            final index = int.parse(state.pathParameters["roundIndex"]!);
            talker.debug("Going to skull king round #$index edit screen");
            return CustomTransitionPage<void>(
              key: state.pageKey,
              child: SkullKingRoundEditScreen(roundIndex: index),
              transitionsBuilder: (_, animation, _, child) => SlideTransition(
                position: animation.drive(
                  Tween<Offset>(
                    begin: const Offset(0.0, 1.0),
                    end: Offset.zero,
                  ).chain(CurveTween(curve: Curves.easeIn)),
                ),
                child: child,
              ),
            );
          },
        ),
      ],
    );
  }

  static GoRoute createStandardGameRoundScreenRoute() {
    return GoRoute(
      path: StandardGameRoundScreen.path,
      pageBuilder: _createBuilder(const StandardGameRoundScreen()),
      routes: [
        GoRoute(
          path: '${StandardGameRoundEditScreen.path}/:roundIndex',
          redirect: redirectIfInvalid,
          pageBuilder: (context, state) {
            final index = int.parse(state.pathParameters["roundIndex"]!);
            talker.debug("Going to standard game round #$index edit screen");
            return CustomTransitionPage<void>(
              key: state.pageKey,
              child: StandardGameRoundEditScreen(roundIndex: index),
              transitionsBuilder: (_, animation, _, child) => SlideTransition(
                position: animation.drive(
                  Tween<Offset>(
                    begin: const Offset(0.0, 1.0),
                    end: Offset.zero,
                  ).chain(CurveTween(curve: Curves.easeIn)),
                ),
                child: child,
              ),
            );
          },
        ),
      ],
    );
  }

  static GoRouter get router => _router;

  /// Leads to the main screen when a parameter of the address is not valid: the pages read them without checking.
  @visibleForTesting
  static String? redirectIfInvalid(BuildContext context, GoRouterState state) {
    final params = state.pathParameters;
    final valid =
        (!params.containsKey("gameType") || GameType.tryFromId(int.tryParse(params["gameType"]!)) != null) &&
        (!params.containsKey("category") || GameCategory.tryFromString(params["category"]) != null) &&
        ["nbMin", "nbMax", "roundIndex"].every((it) {
          final value = params.containsKey(it) ? int.tryParse(params[it]!) : 0;
          return value != null && value >= 0;
        });
    if (valid) {
      return null;
    }
    talker.warning("Invalid parameters ${state.uri}, going back to the main screen.");
    return root;
  }

  static GoRouterPageBuilder _createBuilder(Widget widget) {
    return (context, state) => NoTransitionPage<void>(key: state.pageKey, child: widget);
  }
}
