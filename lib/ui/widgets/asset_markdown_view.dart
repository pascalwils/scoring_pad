import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../common/logger.dart';

/// Opens the address of a link of a document
typedef OpenLink = Future<void> Function(Uri address);

Future<void> _openInBrowser(Uri address) => launchUrl(address, mode: LaunchMode.externalApplication);

/// A Markdown file of the assets, shown with the colors of the theme of the application.
class AssetMarkdownView extends StatefulWidget {
  const AssetMarkdownView({super.key, required this.asset, required this.errorMessage, this.openLink = _openInBrowser});

  final String asset;

  /// Shown when the file cannot be loaded
  final String errorMessage;

  final OpenLink openLink;

  @override
  State<AssetMarkdownView> createState() => _AssetMarkdownViewState();
}

class _AssetMarkdownViewState extends State<AssetMarkdownView> {
  Future<String>? _content;
  String? _loadedAsset;

  /// The file is loaded again only when it changes (another document or language), not at each build.
  Future<String> _load(String asset) {
    if (asset != _loadedAsset) {
      _loadedAsset = asset;
      _content = DefaultAssetBundle.of(context).loadString(asset);
    }
    return _content!;
  }

  Future<void> _tapLink(String? href) async {
    final address = href == null ? null : Uri.tryParse(href);
    if (address == null) {
      return;
    }
    try {
      await widget.openLink(address);
    } catch (e, stackTrace) {
      talker.error("Unable to open the link $address", e, stackTrace);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _load(widget.asset),
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.hasError) {
          // A missing file must not crash the screen
          talker.error("Unable to load ${widget.asset}", snapshot.error);
          return Center(child: Text(widget.errorMessage));
        }
        if (snapshot.hasData) {
          return Markdown(
            data: snapshot.requireData,
            onTapLink: (_, href, _) => _tapLink(href),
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
