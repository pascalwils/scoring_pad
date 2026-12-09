import 'dart:convert';

import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/pubspec.dart';
import 'package:scoring_pad/ui/error_report_sharing.dart';

void main() {
  const errors = '--- 2026-12-09T10:00:00.000Z [flutter]\nStateError: Bad state: disk full\n';
  late List<Email> emails;
  late List<String> shared;

  setUp(() {
    emails = [];
    shared = [];
  });

  Future<void> send({String recipient = 'reports@example.com', Future<void> Function(Email)? composeEmail}) =>
      sendErrorReport(
        errors,
        subject: 'Scoring Pad - Error report',
        recipient: recipient,
        composeEmail: composeEmail ?? (email) async => emails.add(email),
        share: (report, {required subject}) async => shared.add(report),
      );

  test('the report starts with the versions of the application and of the system', () {
    final report = buildErrorReport(errors);
    expect(report, startsWith('Scoring Pad ${Pubspec.version} (build ${Pubspec.versionBuild})\n'));
    expect(report, endsWith(errors));
  });

  test('the mail is ready to be sent: recipient, subject and the report attached', () async {
    await send();

    final email = emails.single;
    expect(email.recipients, ['reports@example.com']);
    expect(email.subject, 'Scoring Pad - Error report');
    expect(email.body, startsWith('Scoring Pad ${Pubspec.version}'));
    final attachment = email.attachments.single;
    expect(attachment.fileName, errorReportFileName);
    expect(attachment.mimeType, 'text/plain');
    expect(utf8.decode(attachment.data!), buildErrorReport(errors));
    // The report is not shared by another way
    expect(shared, isEmpty);
  });

  test('without a recipient, the report is shared with the sheet of the system', () async {
    await send(recipient: '');

    expect(emails, isEmpty);
    expect(shared, [buildErrorReport(errors)]);
  });

  group('when the mail cannot be used, the report is shared with the sheet of the system', () {
    final failures = <String, Object>{
      'no mail application': const FlutterEmailSenderNotAvailableException(),
      'no attachment': const FlutterEmailSenderUnsupportedFeatureException(
        unsupportedFeatures: ['attachments'],
        message: 'Attachments are not supported.',
      ),
      'an error of the plugin': const FlutterEmailSenderPlatformException(code: 'error', message: 'Failed.'),
      'another error': StateError('unexpected'),
    };
    for (final failure in failures.entries) {
      test(failure.key, () async {
        await send(composeEmail: (email) async => throw failure.value);

        expect(shared, [buildErrorReport(errors)]);
      });
    }
  });
}
