import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Anneau de progression dessiné au trait, utilisé pour représenter la part
/// de prises effectuées d'une journée (accueil et calendrier).
class AdherenceRing extends StatelessWidget {
  const AdherenceRing({
    required this.progress,
    required this.color,
    required this.trackColor,
    super.key,
    this.size = 38,
    this.strokeWidth = 3,
    this.child,
  });

  /// Valeur entre 0 et 1.
  final double progress;
  final Color color;
  final Color trackColor;
  final double size;
  final double strokeWidth;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: AdherenceRingPainter(
          progress: progress,
          color: color,
          trackColor: trackColor,
          strokeWidth: strokeWidth,
        ),
        child: child,
      ),
    );
  }
}

/// Peint une piste circulaire puis l'arc correspondant à [progress].
class AdherenceRingPainter extends CustomPainter {
  const AdherenceRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = trackColor;
    canvas.drawCircle(center, radius, track);

    final value = progress.clamp(0.0, 1.0);
    if (value <= 0) return;

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(AdherenceRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
