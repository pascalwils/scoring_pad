import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/widgets/pref_color.dart';

void main() {
  const prefKey = 'color';
  const initialColor = 0xff2196f3;

  Future<PrefServiceCache> pumpScreen(WidgetTester tester, {Brightness brightness = Brightness.dark}) async {
    final service = PrefServiceCache(defaults: {prefKey: initialColor});
    await tester.pumpWidget(
      PrefService(
        service: service,
        child: MaterialApp(
          theme: ThemeData(
            brightness: brightness,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: brightness),
          ),
          locale: const Locale('en'),
          localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: PrefPage(
              children: [PrefColor(title: const Text('Theme color'), pref: prefKey)],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return service;
  }

  Future<void> openPicker(WidgetTester tester) async {
    await tester.tap(find.text('Theme color'));
    await tester.pumpAndSettle();
  }

  Finder pickerTargets() => find.descendant(of: find.byType(MaterialPicker), matching: find.byType(GestureDetector));

  testWidgets('the dialog opens without error', (tester) async {
    await pumpScreen(tester);

    await openPicker(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(MaterialPicker), findsOneWidget);
    expect(find.text('OK'), findsOneWidget);
  });

  for (final brightness in Brightness.values) {
    testWidgets('the palette follows the $brightness theme of the app', (tester) async {
      await pumpScreen(tester, brightness: brightness);

      await openPicker(tester);

      final picker = find.byType(MaterialPicker);
      final appCardColor = Theme.of(tester.element(picker)).cardColor;
      final paletteColor = tester
          .widgetList<Container>(find.descendant(of: picker, matching: find.byType(Container)))
          .map((it) => it.decoration)
          .whereType<BoxDecoration>()
          .map((it) => it.color)
          .whereType<Color>()
          .first;
      // Without a theme for flutter_colorpicker it is the light default one, even in a dark dialog
      expect(paletteColor, appCardColor);
    });
  }

  testWidgets('picking a color stores it', (tester) async {
    final service = await pumpScreen(tester);
    await openPicker(tester);

    await tester.tap(pickerTargets().first); // a family of colors, then one of its shades
    await tester.pumpAndSettle();
    // The shades are in a scrollable list: take a color that is not the one of the first family
    final shade = pickerTargets().last;
    await tester.ensureVisible(shade);
    await tester.pumpAndSettle();
    await tester.tap(shade);
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(AlertDialog), findsNothing);
    expect(service.get<int>(prefKey), isNot(initialColor));
    expect(service.get<int>(prefKey)! >> 24, 0xff);
  });

  testWidgets('closing the dialog without validating keeps the color', (tester) async {
    final service = await pumpScreen(tester);
    await openPicker(tester);

    await tester.tap(pickerTargets().first);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(2, 2)); // outside of the dialog
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(AlertDialog), findsNothing);
    expect(service.get<int>(prefKey), initialColor);
  });
}
