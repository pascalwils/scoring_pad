import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../widgets/asset_markdown_view.dart';

/// The presentation of the application, in the language of the user.
class ReadmeScreen extends StatelessWidget {
  static const String path = 'readme';

  const ReadmeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.aboutViewReadme),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: AssetMarkdownView(
        asset: language == 'en' ? 'README.md' : 'README.$language.md',
        errorMessage: tr.players_error_anotherError,
      ),
    );
  }
}
