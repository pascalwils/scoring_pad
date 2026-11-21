import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_it/watch_it.dart';

import '../../l10n/app_localizations.dart';
import '../../settings/graph_curve_shape.dart';
import '../../settings/pref_keys.dart';
import '../../settings/pref_locale.dart';
import '../../settings/pref_theme.dart';
import '../translation_support.dart';
import '../widgets/pref_color.dart';

class SettingsScreen extends WatchingWidget {
  static const String path = "settings";

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations tr = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.settings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: PrefPage(
        children: [
          PrefTitle(title: Text(tr.prefTitleAppearance)),
          PrefDialogButton(
            title: Text(tr.prefLanguage),
            subtitle: Text(
              PrefLocale.fromPreferences(context).getTranslation(tr),
            ),
            dialog: PrefDialog(
              title: Text(tr.prefLanguage),
              cancel: Text(tr.cancel),
              submit: Text(tr.ok),
              children: [
                PrefRadio(
                  title: Text(tr.languageEnglish),
                  value: PrefLocale.english.getId(),
                  pref: localePrefKey,
                ),
                PrefRadio(
                  title: Text(tr.languageFrench),
                  value: PrefLocale.french.getId(),
                  pref: localePrefKey,
                ),
              ],
            ),
          ),
          PrefDialogButton(
            title: Text(tr.theme),
            subtitle: Text(PrefTheme.fromPreferences(context).getName(tr)),
            dialog: PrefDialog(
              title: Text(tr.theme),
              cancel: Text(tr.cancel),
              submit: Text(tr.ok),
              children: [
                PrefRadio(
                  title: Text(tr.systemTheme),
                  value: PrefTheme.system.name,
                  pref: uiThemePrefKey,
                ),
                PrefRadio(
                  title: Text(tr.lightTheme),
                  value: PrefTheme.light.name,
                  pref: uiThemePrefKey,
                ),
                PrefRadio(
                  title: Text(tr.darkTheme),
                  value: PrefTheme.dark.name,
                  pref: uiThemePrefKey,
                ),
              ],
            ),
          ),
          PrefColor(title: Text(tr.themeColor), pref: uiColorPrefKey),
          PrefTitle(title: Text(tr.prefTitleGraph)),
          PrefDialogButton(
            title: Text(tr.graphCurveShape),
            subtitle: Text(
              GraphCurveShape.fromPreferences(context).getName(tr),
            ),
            dialog: PrefDialog(
              title: Text(tr.graphCurveShape),
              cancel: Text(tr.cancel),
              submit: Text(tr.ok),
              children: [
                PrefRadio(
                  title: Text(tr.graphCurveShapeCurved),
                  value: GraphCurveShape.curved.name,
                  pref: graphCurveShapePrefKey,
                ),
                PrefRadio(
                  title: Text(tr.graphCurveShapeStraight),
                  value: GraphCurveShape.straight.name,
                  pref: graphCurveShapePrefKey,
                ),
                PrefRadio(
                  title: Text(tr.graphCurveShapeStep),
                  value: GraphCurveShape.step.name,
                  pref: graphCurveShapePrefKey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
