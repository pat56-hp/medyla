import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/theme/app_theme.dart';

/// Écran liste des traitements.
///
/// U1 : coquille + en-tête avec bouton filtre à droite.
/// Le contenu complet (liste, cartes traitement, calendrier) arrive en U4.
class TreatmentsListScreen extends StatelessWidget {
  const TreatmentsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: [
          Row(
            children: [
              Text('Traitements', style: theme.textTheme.headlineLarge),
              const Spacer(),
              const _FilterButton(),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: kCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Traitements', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'Liste, cartes traitement et calendrier (U4)',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: kSagePrimaryLight,
        borderRadius: BorderRadius.circular(kRadiusMedium),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.listFilter, size: 16, color: kSagePrimaryDark),
          const SizedBox(width: 6),
          Text(
            'Filtre',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: kSagePrimaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
