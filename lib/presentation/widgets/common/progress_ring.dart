import 'package:flutter/material.dart';
import 'package:medyla/core/constants/colors.dart';

/// Cercle de progression circulaire (anneau) avec contenu centré optionnel.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    required this.value,
    super.key,
    this.size = 96,
    this.strokeWidth = 10,
    this.color = kSagePrimary,
    this.trackColor = kSagePrimaryLight,
    this.child,
  });

  /// Valeur entre 0 et 1.
  final double value;
  final double size;
  final double strokeWidth;
  final Color color;
  final Color trackColor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0).toDouble();

    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: clamped),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (context, animated, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: animated,
                  strokeWidth: strokeWidth,
                  strokeCap: StrokeCap.round,
                  color: color,
                  backgroundColor: trackColor,
                ),
              ),
              if (child != null) child!,
            ],
          );
        },
      ),
    );
  }
}
