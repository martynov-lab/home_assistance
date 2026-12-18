import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Draws a 270° track and the filled part of the CO2 gauge.
class Co2GaugePainter extends CustomPainter {
  const Co2GaugePainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  /// Filled share of the arc, 0..1.
  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  static const double _sweep = math.pi * 1.5;
  static const double _start = math.pi * 0.75;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: (size.shortestSide - strokeWidth) / 2,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;
    canvas.drawArc(rect, _start, _sweep, false, paint..color = trackColor);
    if (progress > 0) {
      canvas.drawArc(
        rect,
        _start,
        _sweep * progress.clamp(0, 1),
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(Co2GaugePainter old) =>
      old.progress != progress ||
      old.color != color ||
      old.trackColor != trackColor;
}
