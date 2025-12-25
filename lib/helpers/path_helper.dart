import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class PathHelper {
  const PathHelper._();

  static Path createAnimatedBorderPath(Path path, double progress) {
    final totalLength = path.computeMetrics().fold(0.0, (double prev, PathMetric metric) => prev + metric.length);
    final currentLength = totalLength * progress;

    final animatedPath = Path();
    double accumulatedLength = 0.0;

    for (final metric in path.computeMetrics()) {
      if (accumulatedLength + metric.length < currentLength) {
        animatedPath.addPath(metric.extractPath(0, metric.length), Offset.zero);
        accumulatedLength += metric.length;
      } else {
        final remainingLength = currentLength - accumulatedLength;
        if (remainingLength > 0) {
          animatedPath.addPath(metric.extractPath(0, remainingLength), Offset.zero);
        }
        break;
      }
    }

    return animatedPath;
  }
}
