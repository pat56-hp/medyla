import 'package:flutter/material.dart';
import 'package:medyla/core/constants/colors.dart';

/// Puce sélectionnable du design system (options unique ou multiple).
class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
    this.semanticLabel,
    this.icon,
    this.compact = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Libellé complet pour les lecteurs d'écran (ex. jour « Lundi » pour « L »).
  final String? semanticLabel;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(compact ? 10 : 11);

    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel ?? label,
      excludeSemantics: semanticLabel != null,
      child: Material(
        color: selected ? kMintSurface : kSurface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? kForest : kHairline,
            width: selected ? 1.3 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 10 : 12,
              vertical: compact ? 8 : 9,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: compact ? 13 : 14,
                    color: selected ? kForest : kSageMuted,
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: compact ? 11.5 : 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.1,
                    color: selected ? kForest : kInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Groupe de puces avec espacement régulier.
class AppChoiceWrap extends StatelessWidget {
  const AppChoiceWrap({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 7, runSpacing: 7, children: children);
  }
}
