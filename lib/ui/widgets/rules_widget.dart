import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../../common/logger.dart';
import '../../l10n/app_localizations.dart';

class RulesWidget extends StatefulWidget {
  static const rulesPathPrefix = "assets/rules";
  static const rulesFileExtension = "md";

  final String? rulesFilename;

  const RulesWidget({super.key, required this.rulesFilename});

  @override
  State<RulesWidget> createState() => _RulesWidgetState();
}

class _RulesWidgetState extends State<RulesWidget> {
  Future<String>? _rules;
  String? _loadedAsset;

  /// The rules are loaded again only when the file changes (the game or the language), not at each build.
  Future<String> _load(String asset) {
    if (asset != _loadedAsset) {
      _loadedAsset = asset;
      _rules = DefaultAssetBundle.of(context).loadString(asset);
    }
    return _rules!;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    final rulesFilename = widget.rulesFilename;
    if (rulesFilename == null) {
      return Center(child: Text(tr.noRulesForThisGame));
    }
    final Locale currentLocale = Localizations.localeOf(context);
    final asset = "${RulesWidget.rulesPathPrefix}/$rulesFilename-$currentLocale.${RulesWidget.rulesFileExtension}";
    return FutureBuilder<String>(
      future: _load(asset),
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.hasError) {
          // A missing file must not crash the screen
          talker.error("Unable to load the rules $asset", snapshot.error);
          return Center(child: Text(tr.noRulesForThisGame));
        }
        if (snapshot.hasData) {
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
}
