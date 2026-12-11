import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scoring_pad/l10n/app_localizations.dart';
import 'package:scoring_pad/ui/screens/readme_screen.dart';
import 'package:scoring_pad/ui/widgets/asset_markdown_view.dart';

/// Gives the documents from the memory, one for each language
class _Bundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final content = switch (key) {
      'README.md' => 'An application to count points.',
      'README.fr.md' => 'Une application pour compter les points.',
      'link.md' => '[The site](https://example.com/authors)',
      _ => throw FlutterError('Unable to load asset: "$key".'),
    };
    return ByteData.sublistView(Uint8List.fromList(content.codeUnits));
  }
}

void main() {
  Widget app(Widget home, {String language = 'en', Brightness brightness = Brightness.light}) => DefaultAssetBundle(
    bundle: _Bundle(),
    child: MaterialApp(
      theme: ThemeData(brightness: brightness),
      locale: Locale(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );

  /// The color of the text that shows [content]
  Color colorOf(WidgetTester tester, String content) {
    final text = tester.widget<RichText>(
      find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText() == content),
    );
    Color? color;
    text.text.visitChildren((span) {
      color = span.style?.color;
      return color == null;
    });
    return color!;
  }

  for (final (language, content) in [
    ('en', 'An application to count points.'),
    ('fr', 'Une application pour compter les points.'),
  ]) {
    testWidgets('shows the presentation in the language of the user: $language', (tester) async {
      await tester.pumpWidget(app(const ReadmeScreen(), language: language));
      await tester.pumpAndSettle();

      expect(find.text(content, findRichText: true), findsOneWidget);
    });
  }

  testWidgets('the text is light with the dark theme', (tester) async {
    await tester.pumpWidget(app(const ReadmeScreen(), brightness: Brightness.dark));
    await tester.pumpAndSettle();

    expect(colorOf(tester, 'An application to count points.').computeLuminance(), greaterThan(0.5));
  });

  testWidgets('a link of a document is opened', (tester) async {
    final opened = <Uri>[];
    await tester.pumpWidget(
      app(
        Scaffold(
          body: AssetMarkdownView(asset: 'link.md', errorMessage: 'error', openLink: (it) async => opened.add(it)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('The site', findRichText: true));

    expect(opened, [Uri.parse('https://example.com/authors')]);
  });
}
