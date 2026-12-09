import 'package:material_ui/material_ui.dart';

import '../../common/error_log.dart';
import '../../l10n/app_localizations.dart';
import 'widget_tools.dart';

/// Entry of a list that tells how many errors were recorded, shares them when it is tapped and deletes them.
class ErrorReportTile extends StatefulWidget {
  const ErrorReportTile({super.key, required this.log, required this.share});

  final ErrorLog log;

  /// Shares the text of the recorded errors
  final Future<void> Function(String errors, String subject) share;

  @override
  State<ErrorReportTile> createState() => _ErrorReportTileState();
}

class _ErrorReportTileState extends State<ErrorReportTile> {
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final count = await widget.log.count();
    if (mounted) {
      setState(() => _count = count);
    }
  }

  Future<void> _share(AppLocalizations tr) async {
    final errors = await widget.log.read();
    if (errors.isNotEmpty) {
      await widget.share(errors, '${tr.appTitle} - ${tr.aboutErrorReport}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.bug_report),
      title: Text(tr.aboutErrorReport),
      subtitle: Text(_count == 0 ? tr.aboutErrorReportNone : tr.aboutErrorReportCount(_count)),
      enabled: _count > 0,
      onTap: _count > 0 ? () => _share(tr) : null,
      trailing: _count == 0
          ? null
          : IconButton(
              icon: const Icon(Icons.delete),
              tooltip: tr.aboutErrorReportDelete,
              onPressed: () => WidgetTools.showConfirmDialog(context, tr.aboutErrorReportDeleteMessage, (_) async {
                await widget.log.clear();
                await _refresh();
              }),
            ),
    );
  }
}
