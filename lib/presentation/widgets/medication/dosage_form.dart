import 'package:flutter/material.dart';

class DosageForm extends StatelessWidget {
  final String? initialDosage;
  final String? initialForm;
  final ValueChanged<String?> onDosageChanged;
  final ValueChanged<String?> onFormChanged;

  const DosageForm({
    super.key,
    required this.initialDosage,
    required this.initialForm,
    required this.onDosageChanged,
    required this.onFormChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          value: initialDosage,
          items:
              [
                    '500mg',
                    '1000mg',
                    '250mg',
                    '200mg',
                    '1g',
                    '5ml',
                    '10ml',
                    'Autre',
                  ]
                  .map(
                    (dose) => DropdownMenuItem(
                      value: dose,
                      child: Text(dose),
                    ),
                  )
                  .toList(),
          onChanged: onDosageChanged,
          decoration: InputDecoration(
            labelText: 'Dosage',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: initialForm,
          items:
              [
                    'Comprimé',
                    'Gélule',
                    'Liquide',
                    'Pommade',
                    'Patch',
                    'Inhalation',
                    'Autre',
                  ]
                  .map(
                    (form) => DropdownMenuItem(
                      value: form,
                      child: Text(form),
                    ),
                  )
                  .toList(),
          onChanged: onFormChanged,
          decoration: InputDecoration(
            labelText: 'Forme',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}
