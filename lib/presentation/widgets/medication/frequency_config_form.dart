import 'package:flutter/material.dart';

class MedicationForm {
  final Map<String, dynamic> config;
  MedicationForm(this.config);
}

class FrequencyConfigForm extends StatelessWidget {
  final MedicationForm config;
  final ValueChanged<MedicationForm> onConfigUpdate;

  const FrequencyConfigForm({
    super.key,
    required this.config,
    required this.onConfigUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Configuration :'),
        if (config.config.containsKey('hours'))
          Text('Heures fixes : ${config.config['hours'] as List<String>}'),
        if (config.config.containsKey('tolerance_min_before'))
          Text('Tolérance min avant : ${config.config['tolerance_min_before']} min'),
        if (config.config.containsKey('tolerance_min_after'))
          Text('Tolérance min après : ${config.config['tolerance_min_after']} min'),
        // Add more fields as needed for other frequency types
      ],
    );
  }
}