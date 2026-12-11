import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:screenshot/screenshot.dart';
import 'package:scoring_pad/ui/screenshot_sharing.dart';
import 'package:share_plus/share_plus.dart';

/// Captures the picture given to it, without any widget
class _Controller extends ScreenshotController {
  _Controller(this.image);

  final Uint8List? image;

  @override
  Future<Uint8List?> capture({double? pixelRatio, Duration delay = const Duration(milliseconds: 20)}) async => image;
}

void main() {
  late List<ShareParams> shared;

  setUp(() => shared = []);

  Future<void> share(Uint8List? image) =>
      shareScreenshot(_Controller(image), inBrowser: true, share: (params) async => shared.add(params));

  test('in a browser, the picture is shared from the memory, with its name', () async {
    final image = Uint8List.fromList([137, 80, 78, 71]);

    await share(image);

    final params = shared.single;
    expect(params.fileNameOverrides, [screenshotFileName]);
    expect(params.files!.single.mimeType, 'image/png');
    expect(await params.files!.single.readAsBytes(), image);
  });

  test('nothing is shared when there is no picture', () async {
    await share(null);

    expect(shared, isEmpty);
  });
}
