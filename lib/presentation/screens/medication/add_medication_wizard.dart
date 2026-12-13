import 'package:flutter/material.dart';
import 'package:medyla/domain/entities/medication.dart';
import 'package:medyla/presentation/widgets/medication/frequency_config_form.dart';

class AddMedicationWizard extends StatefulWidget {
  const AddMedicationWizard({super.key});

  @override
  State<AddMedicationWizard> createState() => _AddMedicationWizardState();
}

class _AddMedicationWizardState extends State<AddMedicationWizard> {
  int _currentStep = 0;
  final List<String> _steps = [
    'Recherche',
    'DosageForme',
    'Frequence',
    'DatesInstructions',
    'Resume',
  ];
  final TextEditingController _searchQuery = TextEditingController();
  Medication? _selectedMedication;
  MedicationForm? _selectedDosageForm;
  AdministrationRoute? _selectedRoute;
  String? _selectedDosage;
  String? _selectedFrequencyType;
  final List<String> _frequencyTypes = [
    'Heures fixes',
    'Intervalle',
    'Fenetres',
    'Jours precis',
    'Cycle',
    'PRN',
  ];
  final Map<String, Map<String, dynamic>> _frequencyConfig = {
    'Heures fixes': {
      'hours': <String>[],
      'tolerance_min_before': 30,
      'tolerance_min_after': 60,
    },
    'Intervalle': {
      'hours': 8,
      'tolerance_min_before': 0,
      'tolerance_min_after': 0,
    },
    'Fenetres': {
      'windows': <String>['matin', 'soir'],
      'tolerance_min_before': 15,
      'tolerance_min_after': 15,
    },
    'Jours precis': {
      'days': <int>[1, 3, 5],
      'tolerance_min_before': 0,
      'tolerance_min_after': 0,
    },
    'Cycle': {
      'on_days': 21,
      'off_days': 7,
      'tolerance_min_before': 0,
      'tolerance_min_after': 0,
    },
    'PRN': {
      'max_per_day': 3,
      'min_interval_hours': 8,
      'tolerance_min_before': 0,
      'tolerance_min_after': 0,
    },
  };

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Widget _buildFrequencySummary() {
    if (_selectedFrequencyType == null) return const SizedBox.shrink();
    final config = _frequencyConfig[_selectedFrequencyType!] ?? const {};
    if (_selectedFrequencyType == 'PRN') {
      return Text(
        'Max ${config['max_per_day']} par jour, min ${config['min_interval_hours']}h entreprises',
      );
    } else {
      return Text(
        'Tolerance : ${config['tolerance_min_before']} min avant, ${config['tolerance_min_after']} min apres',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un medicament'),
        backgroundColor: const Color(0xFF5A8A6A),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _currentStep == 0
                  ? _searchStep()
                  : _currentStep == 1
                  ? _dosageFormStep()
                  : _currentStep == 2
                  ? _frequencyStep()
                  : _currentStep == 3
                  ? _datesInstructionsStep()
                  : _resumeStep(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Etape ${_currentStep + 1} / ${_steps.length}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _currentStep == 0 ? null : _prevStep,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Precédent'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _nextStep,
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFF5A8A6A),
                  foregroundColor: Colors.white,
                ),
                child: _currentStep < _steps.length - 1
                    ? const Text('Suivant')
                    : const Text('Termine'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _searchStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recherche du medicament', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 12),
        TextField(
          controller: _searchQuery,
          decoration: InputDecoration(
            labelText: 'Nom commercial ou DCI',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'ou',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF888888),
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _selectedMedication = Medication(
                id: '',
                name: 'Doliprane 500mg',
                dci: 'Paracetamol',
                dosage: '500mg',
                form: MedicationForm.tablet,
                route: AdministrationRoute.oral,
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              );
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: Colors.grey.shade100,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Recherche manuelle'),
        ),
        const SizedBox(height: 24),
        if (_selectedMedication != null)
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nom: ${_selectedMedication!.name}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('DC: ${_selectedMedication!.dci}'),
                  Text('Dosage: ${_selectedMedication!.dosage}'),
                  Text('Forme: ${_selectedMedication!.form.label}'),
                  Text('Voie: ${_selectedMedication!.route.label}'),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _dosageFormStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Dosage et forme', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 12),
        DropdownButtonFormField<MedicationForm>(
          value: _selectedDosageForm,
          items: MedicationForm.values
              .map(
                (form) => DropdownMenuItem(
                  value: form,
                  child: Text(form.label),
                ),
              )
              .toList(),
          onChanged: (value) => setState(() => _selectedDosageForm = value),
          decoration: InputDecoration(
            labelText: 'Forme',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedDosage,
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
          onChanged: (value) => setState(() => _selectedDosage = value),
          decoration: InputDecoration(
            labelText: 'Dosage',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _frequencyStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Frequence de prise', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _selectedFrequencyType,
          items: _frequencyTypes
              .map((type) => DropdownMenuItem(value: type, child: Text(type)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _selectedFrequencyType = value;
            });
          },
          decoration: InputDecoration(
            labelText: 'Type de frequence',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_selectedFrequencyType != null)
          FrequencyConfigForm(
            type: _selectedFrequencyType!,
            config: _frequencyConfig[_selectedFrequencyType]!,
            onConfigUpdate: (config) => setState(
              () => _frequencyConfig[_selectedFrequencyType!] = config,
            ),
          ),
      ],
    );
  }

  Widget _datesInstructionsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Dates et instructions', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 12),
        Text(
          'Durée de traitement : 30 jours',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Instructions :',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          'Prendre $_selectedDosage $_selectedDosageForm a chaque jour',
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 24),
        Text(
          'Effet du medicament (1-5) :',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  // TODO: handle effect rating
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: index == _currentStep - 1
                        ? Colors.grey.shade200
                        : Colors.transparent,
                    border: Border.all(
                      color: index == _currentStep - 1
                          ? Colors.grey.shade400
                          : Colors.transparent,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontWeight: index == _currentStep - 1
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _resumeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Resume', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nom: ${_selectedMedication!.name}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('DC: ${_selectedMedication!.dci}'),
                Text(
                  'Dosage: $_selectedDosage',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Forme: ${_selectedDosageForm?.label}'),
                Text('Voie: ${_selectedRoute?.label}'),
                Text(
                  'Frequence: $_selectedFrequencyType',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                _buildFrequencySummary(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Medicament ajoute avec succes !')),
            );
            Navigator.pop(context);
          },
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFF5A8A6A),
            foregroundColor: Colors.white,
          ),
          child: const Text('Termine'),
        ),
      ],
    );
  }
}
