import 'package:animated_textfield/helpers/path_helper.dart';
import 'package:flutter/material.dart';

class AnimatedBorderPainter extends CustomPainter {
  final double progress;
  final Color? borderColor, focusedBorderColor;
  final double borderWidth;

  AnimatedBorderPainter({this.progress = 0.0, this.borderColor, this.focusedBorderColor, this.borderWidth = 3.0});

  @override
  void paint(Canvas canvas, Size size) {
    /// Base paint for the border
    final basePaint = Paint()
      ..color = borderColor ?? Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    /// This paint can be used later for animated progress
    final progressPaint = Paint()
      ..color = focusedBorderColor ?? Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    /// Draw the base border
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(8.0));
    final basePath = Path()..addRRect(rrect);
    canvas.drawPath(basePath, basePaint);

    /// Here you can add logic to draw the animated border based on progress
    final upperSegmentPath = Path()
      ..moveTo(0, size.height / 2)
      ..lineTo(0, 8)
      ..quadraticBezierTo(0, 0, 8, 0)
      ..lineTo(size.width - 8, 0)
      ..quadraticBezierTo(size.width, 0, size.width, 8)
      ..lineTo(size.width, size.height / 2);

    final lowerSegmentPath = Path()
      ..moveTo(0, size.height / 2)
      ..lineTo(0, size.height - 8)
      ..quadraticBezierTo(0, size.height, 8, size.height)
      ..lineTo(size.width - 8, size.height)
      ..quadraticBezierTo(size.width, size.height, size.width, size.height - 8)
      ..lineTo(size.width, size.height / 2);

    final p1 = PathHelper.createAnimatedBorderPath(upperSegmentPath, progress);
    final p2 = PathHelper.createAnimatedBorderPath(lowerSegmentPath, progress);
    canvas.drawPath(p1, progressPaint);
    canvas.drawPath(p2, progressPaint);
  }

  @override
  bool shouldRepaint(AnimatedBorderPainter oldDelegate) => true;
}
