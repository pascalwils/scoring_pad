import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:watch_it/watch_it.dart';

import 'app_router.dart';
import 'common/error_log.dart';
import 'common/logger.dart';
import 'injection.dart';
import 'l10n/app_localizations.dart';
import 'settings/pref_keys.dart';
import 'settings/pref_locale.dart';
import 'settings/pref_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode && errorReportingSupported) {
    // Before anything else, to keep the errors of the start of the application too
    installErrorReporting(errorLog);
  }

  await setupDependencies();

  runApp(PrefService(service: di<PrefServiceShared>(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = _getBrightness(context);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      // Title shown by the system, for instance in the list of the recent applications
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: ThemeData(
        brightness: brightness,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(PrefService.of(context).get(uiColorPrefKey)),
          brightness: brightness,
        ),
      ),
      routerConfig: AppRouter.router,
      locale: PrefLocale.fromPreferences(context).getLocale(),
      localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }

  Brightness _getBrightness(BuildContext context) {
    switch (PrefTheme.fromPreferences(context)) {
      case PrefTheme.light:
        return Brightness.light;
      case PrefTheme.dark:
        return Brightness.dark;
      default:
        return MediaQuery.of(context).platformBrightness;
    }
  }
}
