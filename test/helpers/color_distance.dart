import 'dart:math';

import 'package:material_ui/material_ui.dart';

double _linear(double v) => v <= 0.04045 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4).toDouble();

/// Contrast ratio of two colors, as defined by the WCAG (from 1 to 21)
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

({double l, double a, double b}) _toLab(Color color) {
  final r = _linear(color.r);
  final g = _linear(color.g);
  final b = _linear(color.b);
  final x = (0.4124564 * r + 0.3575761 * g + 0.1804375 * b) / 0.95047;
  final y = 0.2126729 * r + 0.7151522 * g + 0.0721750 * b;
  final z = (0.0193339 * r + 0.1191920 * g + 0.9503041 * b) / 1.08883;
  double f(double t) => t > 216 / 24389 ? pow(t, 1 / 3).toDouble() : (24389 / 27 * t + 16) / 116;
  final fx = f(x);
  final fy = f(y);
  final fz = f(z);
  return (l: 116 * fy - 16, a: 500 * (fx - fy), b: 200 * (fy - fz));
}

double _rad(double degrees) => degrees * pi / 180;

/// Perceived difference between two colors, CIEDE2000: 1 is barely visible, 10 is clearly visible side by side
double colorDistance(Color first, Color second) {
  final c1 = _toLab(first);
  final c2 = _toLab(second);
  final meanChroma = (sqrt(c1.a * c1.a + c1.b * c1.b) + sqrt(c2.a * c2.a + c2.b * c2.b)) / 2;
  final g = 0.5 * (1 - sqrt(pow(meanChroma, 7) / (pow(meanChroma, 7) + pow(25, 7))));
  final a1 = (1 + g) * c1.a;
  final a2 = (1 + g) * c2.a;
  final chroma1 = sqrt(a1 * a1 + c1.b * c1.b);
  final chroma2 = sqrt(a2 * a2 + c2.b * c2.b);
  final hue1 = (atan2(c1.b, a1) * 180 / pi) % 360;
  final hue2 = (atan2(c2.b, a2) * 180 / pi) % 360;

  final deltaL = c2.l - c1.l;
  final deltaC = chroma2 - chroma1;
  var deltaHue = 0.0;
  if (chroma1 * chroma2 != 0) {
    deltaHue = hue2 - hue1;
    if (deltaHue > 180) deltaHue -= 360;
    if (deltaHue < -180) deltaHue += 360;
  }
  final deltaH = 2 * sqrt(chroma1 * chroma2) * sin(_rad(deltaHue / 2));

  final meanL = (c1.l + c2.l) / 2;
  final meanC = (chroma1 + chroma2) / 2;
  var meanHue = hue1 + hue2;
  if (chroma1 * chroma2 != 0) {
    meanHue = (hue1 + hue2) / 2;
    if ((hue1 - hue2).abs() > 180) meanHue += hue1 + hue2 < 360 ? 180 : -180;
  }
  final t =
      1 -
      0.17 * cos(_rad(meanHue - 30)) +
      0.24 * cos(_rad(2 * meanHue)) +
      0.32 * cos(_rad(3 * meanHue + 6)) -
      0.20 * cos(_rad(4 * meanHue - 63));
  final deltaTheta = 30 * exp(-pow((meanHue - 275) / 25, 2));
  final rc = 2 * sqrt(pow(meanC, 7) / (pow(meanC, 7) + pow(25, 7)));
  final sl = 1 + 0.015 * pow(meanL - 50, 2) / sqrt(20 + pow(meanL - 50, 2));
  final sc = 1 + 0.045 * meanC;
  final sh = 1 + 0.015 * meanC * t;
  final rt = -sin(_rad(2 * deltaTheta)) * rc;

  final lTerm = deltaL / sl;
  final cTerm = deltaC / sc;
  final hTerm = deltaH / sh;
  return sqrt(lTerm * lTerm + cTerm * cTerm + hTerm * hTerm + rt * cTerm * hTerm);
}
