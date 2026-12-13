import 'package:flutter/material.dart';

/// Formulaire de configuration d'une fréquence de prise.
/// UI uniquement : affiche et édite la configuration passée par le wizard.
class FrequencyConfigForm extends StatelessWidget {
  const FrequencyConfigForm({
    super.key,
    required this.type,
    required this.config,
    required this.onConfigUpdate,
  });

  /// Type de fréquence (Heures fixes, Intervalle, PRN, ...).
  final String type;

  /// Configuration courante (clé/valeur) pour ce type.
  final Map<String, dynamic> config;

  /// Appelé lorsqu'une valeur de configuration change.
  final ValueChanged<Map<String, dynamic>> onConfigUpdate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = config.entries.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Configuration : $type', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          Text(
            'Aucun paramètre pour ce type.',
            style: theme.textTheme.bodySmall,
          )
        else
          ...entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entry.key, style: theme.textTheme.bodyMedium),
                  Text(
                    '${entry.value}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
