// Only to theme flutter_colorpicker, see _withFlutterTheme. The library is deprecated, but the package still reads its
// theme: the import has to stay until the package uses material_ui, or is replaced.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter_material show Theme, ThemeData;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:pref/pref.dart';

import '../../l10n/app_localizations.dart';

class PrefColor extends StatelessWidget {
  static const int defaultColor = 0xffffffff;
  static const double circleDiameter = 32;

  const PrefColor({super.key, this.title, required this.pref, this.subtitle, this.onChange, this.disabled});

  final Widget? title;

  final Widget? subtitle;

  final String pref;

  final bool? disabled;

  final ValueChanged<Color>? onChange;

  @override
  Widget build(BuildContext context) {
    return PrefCustom<int>(
      pref: pref,
      title: title,
      subtitle: subtitle,
      onChange: onChange == null ? null : (v) => onChange!(Color(v ?? defaultColor)),
      disabled: disabled,
      onTap: _tap,
      builder: (c, v) => Container(
        width: circleDiameter,
        height: circleDiameter,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Color(v ?? defaultColor)),
      ),
    );
  }

  /// flutter_colorpicker reads the colors of its panel from the theme of Flutter's own material library
  /// (`package:flutter/material.dart`), which is not the one of this app (material_ui).
  /// Without a theme of that library above it, it falls back on the default light theme,
  /// so the panel is white in a dark dialog.
  /// This gives it the brightness and the card color of the theme of the app.
  static Widget _withFlutterTheme(BuildContext context, Widget picker) {
    final theme = Theme.of(context);
    return flutter_material.Theme(
      data: flutter_material.ThemeData(brightness: theme.brightness, cardColor: theme.cardColor),
      child: picker,
    );
  }

  Future<int?> _tap(BuildContext context, int? value) async {
    var newValue = value ?? defaultColor;
    AppLocalizations tr = AppLocalizations.of(context);

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: _withFlutterTheme(
          context,
          MaterialPicker(
            pickerColor: Color(newValue),
            onColorChanged: (color) {
              newValue = color.toARGB32();
            },
          ),
        ),
        actions: [
          ElevatedButton(
            child: Text(tr.ok),
            onPressed: () {
              Navigator.of(context).pop(true);
            },
          ),
        ],
      ),
    );

    return result == true ? newValue : value;
  }
}
