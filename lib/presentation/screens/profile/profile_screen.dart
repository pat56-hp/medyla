import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/theme/app_theme.dart';

/// Écran profil / réglages.
///
/// U1 : coquille + en-tête. Le contenu complet arrive en U5.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: [
          Text('Profil', style: theme.textTheme.headlineLarge),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: kCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Profil & réglages', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'Réglages, notifications, export/import, RGPD (U5)',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Entrée temporaire de développement pour prévisualiser U2.
          TextButton.icon(
            onPressed: () => context.push('/ui-kit'),
            icon: const Icon(LucideIcons.sparkles, size: 16),
            label: const Text('Kit UI (dev)'),
          ),
        ],
      ),
    );
  }
}
