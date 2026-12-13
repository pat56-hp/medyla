import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/domain/entities/dose_event.dart';
import 'package:medyla/presentation/widgets/common/app_card.dart';
import 'package:medyla/presentation/widgets/common/app_image.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';
import 'package:medyla/presentation/widgets/common/progress_ring.dart';
import 'package:medyla/presentation/widgets/common/section_header.dart';
import 'package:medyla/presentation/widgets/common/status_badge.dart';

/// Écran de prévisualisation du design system (U2).
/// Route de développement, non accessible depuis la navigation principale.
class UiKitScreen extends StatelessWidget {
  const UiKitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Kit UI (dev)'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          _Section(
            title: 'Cartes',
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Doliprane 500 mg',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Carte avec coins arrondis et ombre douce.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          _Section(
            title: 'Cercle de progression',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ProgressRing(
                  value: 0.25,
                  size: 88,
                  child: const Icon(
                    LucideIcons.pill,
                    color: kSagePrimaryDark,
                  ),
                ),
                ProgressRing(
                  value: 0.62,
                  size: 88,
                  strokeWidth: 9,
                  child: Text(
                    '62%',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const ProgressRing(
                  value: 1,
                  size: 88,
                  child: Icon(
                    LucideIcons.check,
                    color: kSagePrimaryDark,
                  ),
                ),
              ],
            ),
          ),
          _Section(
            title: 'Badges de statut',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: DoseStatus.values
                  .map((status) => StatusBadge(status: status))
                  .toList(),
            ),
          ),
          _Section(
            title: 'Image',
            child: Row(
              children: [
                AppImage(
                  image: const AssetImage('assets/icon.png'),
                  width: 80,
                  height: 80,
                ),
                const SizedBox(width: 12),
                const AppImage(width: 80, height: 80),
                const SizedBox(width: 12),
                const AppImage(radius: 40, width: 56, height: 56),
              ],
            ),
          ),
          _Section(
            title: 'En-tête de section',
            child: SectionHeader(
              title: 'Traitements récents',
              onTrailingTap: () {},
            ),
          ),
          _Section(
            title: 'Boutons icône',
            child: Row(
              children: [
                CircleIconButton(
                  icon: LucideIcons.bell,
                  onPressed: () {},
                ),
                const SizedBox(width: 12),
                const CircleIconButton(icon: LucideIcons.calendar),
                const SizedBox(width: 12),
                CircleIconButton(
                  icon: LucideIcons.plus,
                  onPressed: () {},
                  background: kSagePrimary,
                  foreground: kSurface,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: kTextSecondary,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
