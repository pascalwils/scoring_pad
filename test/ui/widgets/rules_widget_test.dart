import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/widgets/rules_widget.dart';

/// Gives the rules of a game from the memory, nothing for the other files
class _Bundle extends CachingAssetBundle {
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;
    if (key == 'assets/rules/known-en.md') {
      return ByteData.sublistView(Uint8List.fromList('# Known rules'.codeUnits));
    }
    throw FlutterError('Unable to load asset: "$key".');
  }
}

void main() {
  final tr = AppLocalizations.supportedLocales;

  Widget app(AssetBundle bundle, String? filename) => DefaultAssetBundle(
    bundle: bundle,
    child: MaterialApp(
      locale: tr.firstWhere((it) => it.languageCode == 'en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: RulesWidget(rulesFilename: filename)),
    ),
  );

  testWidgets('shows the rules of the game', (tester) async {
    await tester.pumpWidget(app(_Bundle(), 'known'));
    await tester.pumpAndSettle();
    expect(find.text('Known rules'), findsOneWidget);
  });

  testWidgets('a missing file of rules does not crash the screen', (tester) async {
    await tester.pumpWidget(app(_Bundle(), 'missing'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('No rules for this game.'), findsOneWidget);
  });

  testWidgets('a game without rules says so', (tester) async {
    await tester.pumpWidget(app(_Bundle(), null));
    expect(find.text('No rules for this game.'), findsOneWidget);
  });

  testWidgets('the rules are not loaded again at each build', (tester) async {
    final bundle = _Bundle();
    await tester.pumpWidget(app(bundle, 'known'));
    await tester.pumpAndSettle();
    final loads = bundle.loads;
    await tester.pumpWidget(app(bundle, 'known'));
    await tester.pumpAndSettle();
    expect(bundle.loads, loads);
  });
}
