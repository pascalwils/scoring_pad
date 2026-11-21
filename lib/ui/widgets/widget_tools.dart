import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class WidgetTools {
  // Prevent construction of this utility class
  WidgetTools._();

  static Future<void> showConfirmDialog(BuildContext context, String text, void Function(BuildContext) callback) {
    AppLocalizations tr = AppLocalizations.of(context);
    return showDialog(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(tr.warning),
          content: Text(text, softWrap: true),
          actions: [
            TextButton(
              child: Text(tr.no),
              onPressed: () {
                Navigator.pop(dialogContext);
                callback(context);
              },
            ),
            TextButton(child: Text(tr.yes), onPressed: () => Navigator.pop(dialogContext)),
          ],
        );
      },
    );
  }

  static Future<void> showAlertDialog({
    required BuildContext context,
    required String title,
    required List<Widget> content,
  }) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        AppLocalizations tr = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(child: ListBody(children: content)),
          actions: [
            TextButton(
              child: Text(tr.ok),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  static void showNextRoundDialog(BuildContext context, void Function() nextRound) {
    AppLocalizations tr = AppLocalizations.of(context);
    // set up the buttons
    Widget cancelButton = TextButton(child: Text(tr.cancel), onPressed: () => Navigator.of(context).pop());
    Widget continueButton = TextButton(
      child: Text(tr.nextRound),
      onPressed: () {
        Navigator.of(context).pop();
        nextRound();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(tr.startNextRoundTitle),
      content: Text(tr.startNextRoundText),
      actions: [cancelButton, continueButton],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  static void showEndGameDialog(BuildContext context, void Function() endGame) {
    AppLocalizations tr = AppLocalizations.of(context);
    // set up the buttons
    Widget cancelButton = TextButton(child: Text(tr.cancel), onPressed: () => Navigator.of(context).pop());
    Widget continueButton = TextButton(
      child: Text(tr.endGame),
      onPressed: () {
        Navigator.of(context).pop();
        endGame();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(tr.endGameTitle),
      content: Text(tr.endGameText),
      actions: [cancelButton, continueButton],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
