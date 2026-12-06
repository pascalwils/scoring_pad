import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/app_router.dart';
import 'package:scoring_pad/data/game_category.dart';
import 'package:scoring_pad/data/models/game_type.dart';

void main() {
  group('identifiers', () {
    test('an unknown game or category is not found', () {
      expect(GameType.tryFromId(null), isNull);
      expect(GameType.tryFromId(12), isNull);
      expect(GameType.tryFromId(GameType.skullking.id), GameType.skullking);
      expect(GameCategory.tryFromString(null), isNull);
      expect(GameCategory.tryFromString('toys'), isNull);
      expect(GameCategory.tryFromString('card'), GameCategory.card);
    });
  });

  group('addresses', () {
    late GoRouter router;

    GoRoute page(String path, {List<RouteBase> routes = const []}) => GoRoute(
      path: path,
      redirect: path == '/' ? null : AppRouter.redirectIfInvalid,
      builder: (context, state) => Text('page $path'),
      routes: routes,
    );

    setUp(() {
      router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const Text('main'),
            routes: [
              page('category/:category'),
              page('start/:gameType', routes: [page('players/:nbMin/:nbMax'), page('edit/:roundIndex')]),
            ],
          ),
        ],
      );
    });

    Future<void> go(WidgetTester tester, String location) async {
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      router.go(location);
      await tester.pumpAndSettle();
    }

    testWidgets('a valid address is kept', (tester) async {
      await go(tester, '/start/${GameType.take5.id}/players/2/6');
      expect(find.text('page players/:nbMin/:nbMax'), findsOneWidget);
    });

    for (final location in [
      '/start/abc',
      '/start/12',
      '/start/${432}/players/a/6',
      '/start/${432}/edit/-1',
      '/start/${432}/edit/x',
      '/category/toys',
    ]) {
      testWidgets('the invalid address $location leads to the main screen', (tester) async {
        await go(tester, location);
        expect(tester.takeException(), isNull);
        expect(find.text('main'), findsOneWidget);
      });
    }
  });
}
