import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

import '../common/logger.dart';

/// Name of the picture that is shared, or downloaded by the browser
const screenshotFileName = 'scoreboard.png';

/// Shares the content described by [params]
typedef ShareContent = Future<void> Function(ShareParams params);

Future<void> _share(ShareParams params) => SharePlus.instance.share(params);

/// Captures the widget tree of the [controller] and shares it as a picture.
///
/// On the devices, the picture is written in the temporary directory: it contains the names of the players,
/// so it must not stay in the documents of the application.
/// A browser has no file system: the picture is given from the memory, and downloaded when the browser cannot share it.
Future<void> shareScreenshot(
  ScreenshotController controller, {
  bool inBrowser = kIsWeb,
  ShareContent share = _share,
}) async {
  try {
    final image = await controller.capture(delay: const Duration(milliseconds: 10));
    if (image == null) {
      return;
    }
    // The captured bytes are a PNG
    if (inBrowser) {
      await share(
        ShareParams(
          files: [XFile.fromData(image, mimeType: 'image/png')],
          // The name of a file made from the memory is ignored by the browsers
          fileNameOverrides: [screenshotFileName],
        ),
      );
    } else {
      final directory = await getTemporaryDirectory();
      final file = await File('${directory.path}/$screenshotFileName').writeAsBytes(image, flush: true);
      await share(ShareParams(files: [XFile(file.path, mimeType: 'image/png')]));
    }
  } catch (e) {
    talker.error("Unable to share the screenshot", e);
  }
}
