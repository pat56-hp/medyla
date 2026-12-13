import 'package:flutter/material.dart';
import 'package:medyla/core/constants/colors.dart';

/// Bouton icône circulaire réutilisable (header, actions secondaires).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    required this.icon,
    super.key,
    this.onPressed,
    this.size = 40,
    this.iconSize = 18,
    this.background = kSagePrimaryLight,
    this.foreground = kSagePrimaryDark,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final double iconSize;
  final Color background;
  final Color foreground;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = Semantics(
      button: true,
      label: tooltip,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, size: iconSize, color: foreground),
          ),
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}
