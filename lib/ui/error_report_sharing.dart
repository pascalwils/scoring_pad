import 'dart:convert';

import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:universal_io/io.dart';

import '../common/logger.dart';
import '../pubspec.dart';

/// Address that receives the reports. It can be replaced when the application is built:
/// `flutter build apk --release --dart-define=ERROR_REPORT_EMAIL=address@example.com`.
/// When it is empty, the report is shared with the sheet of the system instead, and the user chooses where it goes.
const errorReportRecipient = String.fromEnvironment('ERROR_REPORT_EMAIL', defaultValue: 'scoring-pad@mailo.com');

/// Name of the file that is attached to the mail, or shared
const errorReportFileName = 'error-report.txt';

/// The version of the application and of the system, to put at the beginning of a report
String buildErrorReportHeader() {
  return 'Scoring Pad ${Pubspec.version} (build ${Pubspec.versionBuild})\n'
      '${Platform.operatingSystem} ${Platform.operatingSystemVersion}\n';
}

/// The text of a report: the header, then the recorded errors
String buildErrorReport(String errors) => '${buildErrorReportHeader()}\n$errors';

/// Opens the mail application with the report attached
typedef ComposeEmail = Future<void> Function(Email email);

/// Shares the report with the sheet of the system
typedef ShareReport = Future<void> Function(String report, {required String subject});

Future<void> _composeEmail(Email email) => FlutterEmailSender.send(email);

/// Sends the report of the recorded [errors], so that whoever can fix the problem receives it.
///
/// With a [recipient], the mail application opens with the recipient, the subject and the report attached: the user
/// only has to send it. When there is no recipient, no mail application, or when it cannot attach a file, the report
/// is shared with the sheet of the system.
Future<void> sendErrorReport(
  String errors, {
  required String subject,
  String recipient = errorReportRecipient,
  ComposeEmail composeEmail = _composeEmail,
  ShareReport share = shareErrorReport,
}) async {
  final report = buildErrorReport(errors);
  if (recipient.isNotEmpty) {
    try {
      await composeEmail(
        Email(
          recipients: [recipient],
          subject: subject,
          body: '${buildErrorReportHeader()}\n',
          attachments: [
            EmailAttachment.data(utf8.encode(report), fileName: errorReportFileName, mimeType: 'text/plain'),
          ],
        ),
      );
      return;
    } on FlutterEmailSenderException catch (e) {
      talker.warning("The mail application cannot be used for the error report: $e");
    } catch (e, stackTrace) {
      talker.error("Unable to send the error report by mail", e, stackTrace);
    }
  }
  await share(report, subject: subject);
}

/// Shares the [report] as a text file, to send it to whom can fix the problem.
///
/// The file is written in the temporary directory, it must not stay in the files of the application.
Future<void> shareErrorReport(String report, {required String subject}) async {
  try {
    final directory = await getTemporaryDirectory();
    final file = await File('${directory.path}/$errorReportFileName').writeAsString(report, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/plain')],
        subject: subject,
      ),
    );
  } catch (e, stackTrace) {
    talker.error("Unable to share the error report", e, stackTrace);
  }
}
