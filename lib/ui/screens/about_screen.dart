import 'package:about/about.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../common/error_log.dart';
import '../../common/logger.dart';
import '../../pubspec.dart';
import '../error_report_sharing.dart';
import '../widgets/error_report_tile.dart';
import 'readme_screen.dart';
import '../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  static const String path = 'about';

  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    return AboutPage(
      scaffoldBuilder: (_, _, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(tr.appTitle),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                context.pop();
              },
            ),
          ),
          body: child,
        );
      },
      values: {'year': DateTime.now().year.toString()},
      title: Text(tr.about),
      applicationVersion: tr.aboutVersion(Pubspec.version, Pubspec.versionBuild.toString()),
      applicationDescription: Column(
        children: [
          Text(tr.appDescriptionLine1, textAlign: TextAlign.justify),
          const SizedBox(height: 12),
          Text(tr.appDescriptionLine2, textAlign: TextAlign.justify),
        ],
      ),
      applicationIcon: SizedBox(
        width: 200,
        height: 200,
        child: Image.asset("assets/icons/app_icon.webp", fit: BoxFit.scaleDown),
      ),
      applicationLegalese: 'Copyright © Pascal WILS, {{ year }}',
      children: <Widget>[
        ListTile(
          leading: const Icon(Icons.all_inclusive),
          title: Text(tr.aboutViewReadme),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/$path/${ReadmeScreen.path}'),
        ),
        LicensesPageListTile(title: Text(tr.aboutOpenSourceLicenses), icon: const Icon(Icons.favorite)),
        if (errorReportingSupported)
          ErrorReportTile(
            log: errorLog,
            share: (errors, subject) => sendErrorReport(errors, subject: subject),
          ),
      ],
    );
  }
}
