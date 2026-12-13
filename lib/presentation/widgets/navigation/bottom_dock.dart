import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';

/// Barre de navigation basse façon « pilule » translucide avec le bouton « + »
/// complètement excentré à droite.
///
/// Contient 3 onglets : Accueil, Traitements, Profil.
/// Le calendrier n'y figure pas (il s'ouvre depuis l'accueil).
class BottomDock extends StatelessWidget {
  const BottomDock({
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onAddPressed,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onAddPressed;

  static const List<({IconData icon, String label})> _items = [
    (icon: LucideIcons.house, label: 'Accueil'),
    (icon: LucideIcons.pill, label: 'Traitements'),
    (icon: LucideIcons.user, label: 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 68,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  BoxShadow(
                    color: kForest.withValues(alpha: 0.10),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(34),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          kSurface.withValues(alpha: 0.62),
                          kSurface.withValues(alpha: 0.34),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(34),
                      border: Border.all(
                        color: kSurface.withValues(alpha: 0.85),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      children: List.generate(
                        _items.length,
                        (i) => Expanded(
                          child: _DockItem(
                            icon: _items[i].icon,
                            label: _items[i].label,
                            selected: selectedIndex == i,
                            onTap: () => onTabSelected(i),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          _AddButton(onPressed: onAddPressed),
        ],
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? kSagePrimaryDark : kTextSecondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: selected ? kSagePrimaryLight : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? kTextPrimary : kTextSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Ajouter un traitement',
      child: Material(
        color: kSurface,
        shape: const CircleBorder(),
        elevation: 8,
        shadowColor: kForest.withValues(alpha: 0.55),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const SizedBox(
            width: 64,
            height: 64,
            child: Icon(LucideIcons.plus, size: 28, color: kTextPrimary),
          ),
        ),
      ),
    );
  }
}
