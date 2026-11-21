import 'package:material_ui/material_ui.dart';
import 'package:pref/pref.dart';

import 'pref_keys.dart';

enum GraphCurveShape {
  straight,
  curved,
  step;

  static GraphCurveShape fromPreferences(BuildContext context) {
    final name = PrefService.of(context).get(graphCurveShapePrefKey);
    return GraphCurveShape.values.firstWhere(
      (e) => e.name == name,
      orElse: () => GraphCurveShape.curved,
    );
  }
}
