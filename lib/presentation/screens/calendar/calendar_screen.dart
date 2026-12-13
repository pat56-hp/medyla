import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/theme/app_theme.dart';

/// Écran calendrier plein écran (hors bottom bar).
///
/// Ouvert depuis la ligne de jours de l'accueil. Affiche tous les jours
/// du calendrier. Le contenu détaillé (heatmap, stats) arrive en U3/U4.
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Calendrier'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: kCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Calendrier', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'Vue mensuelle complète (U3/U4)',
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
