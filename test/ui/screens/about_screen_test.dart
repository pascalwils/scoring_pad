import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/pubspec.dart';
import 'package:scoring_pad/ui/screens/about_screen.dart';

void main() {
  testWidgets('the about screen shows the version and the error report', (tester) async {
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const AboutScreen())],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale('en'),
        localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.textContaining('Version ${Pubspec.version}'), findsOneWidget);
    expect(find.text('Error report'), findsOneWidget);
  });
}
