import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import '../common/error_log.dart';
import '../l10n/app_localizations.dart';
import '../settings/pref_keys.dart';
import 'error_report_sharing.dart';

/// Sends the errors that were recorded: the text of the errors, and the subject of the mail
typedef SendErrorReport = Future<void> Function(String errors, String subject);

/// When an error was recorded since the last time the user was asked, offers to send the report.
///
/// It is the way to report a problem when the application plants, without having to find the about screen. The user is
/// asked once for each error: whatever the answer, the errors recorded until now are not offered again.
Future<void> offerErrorReport(
  BuildContext context, {
  required ErrorLog log,
  required BasePrefService prefs,
  SendErrorReport? send,
}) async {
  final lastError = await log.lastRecordedAt();
  if (lastError == null || !context.mounted) {
    return;
  }
  final acknowledged = DateTime.tryParse(prefs.get<String>(errorReportAcknowledgedPrefKey) ?? '');
  if (acknowledged != null && !lastError.isAfter(acknowledged)) {
    return;
  }

  final tr = AppLocalizations.of(context);
  final wanted = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      title: Text(tr.errorReportPromptTitle),
      content: Text(tr.errorReportPromptMessage),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(tr.errorReportPromptLater)),
        TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(tr.errorReportPromptSend)),
      ],
    ),
  );
  await prefs.set(errorReportAcknowledgedPrefKey, lastError.toUtc().toIso8601String());
  if (wanted == true) {
    final errors = await log.read();
    if (errors.isNotEmpty) {
      await (send ?? (errors, subject) => sendErrorReport(errors, subject: subject))(
        errors,
        '${tr.appTitle} - ${tr.aboutErrorReport}',
      );
    }
  }
}
