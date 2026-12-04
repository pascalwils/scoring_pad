import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:talker/talker.dart';

final _talker = Talker();

/// Captures the widget tree of the [controller] and shares it as a picture.
///
/// The picture is written in the temporary directory: it contains the names of the players,
/// so it must not stay in the documents of the application.
Future<void> shareScreenshot(ScreenshotController controller) async {
  try {
    final image = await controller.capture(delay: const Duration(milliseconds: 10));
    if (image == null) {
      return;
    }
    final directory = await getTemporaryDirectory();
    // The captured bytes are a PNG
    final file = await File('${directory.path}/scoreboard.png').writeAsBytes(image, flush: true);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path, mimeType: 'image/png')]));
  } catch (e) {
    _talker.error("Unable to share the screenshot", e);
  }
}
