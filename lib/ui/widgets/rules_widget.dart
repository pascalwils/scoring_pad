import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../../l10n/app_localizations.dart';

class RulesWidget extends StatelessWidget {
  static const rulesPathPrefix = "assets/rules";
  static const rulesFileExtension = "md";

  final String? rulesFilename;

  const RulesWidget({super.key, required this.rulesFilename});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    if (rulesFilename != null) {
      final Locale currentLocale = Localizations.localeOf(context);
      return FutureBuilder<String>(
        future: DefaultAssetBundle.of(
          context,
        ).loadString("$rulesPathPrefix/$rulesFilename-$currentLocale.$rulesFileExtension"),
        builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Markdown(
              data: snapshot.requireData,
              styleSheet: MarkdownStyleSheet.fromMaterialUiTheme(Theme.of(context)).copyWith(
                blockquoteDecoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      );
    }
    return Center(child: Text(tr.noRulesForThisGame));
  }
}
