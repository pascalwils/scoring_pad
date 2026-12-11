import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'asset_markdown_view.dart';

class RulesWidget extends StatelessWidget {
  static const rulesPathPrefix = "assets/rules";
  static const rulesFileExtension = "md";

  final String? rulesFilename;

  const RulesWidget({super.key, required this.rulesFilename});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    final filename = rulesFilename;
    if (filename == null) {
      return Center(child: Text(tr.noRulesForThisGame));
    }
    final Locale currentLocale = Localizations.localeOf(context);
    return AssetMarkdownView(
      asset: "$rulesPathPrefix/$filename-$currentLocale.$rulesFileExtension",
      errorMessage: tr.noRulesForThisGame,
    );
  }
}
