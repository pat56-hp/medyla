import 'package:medyla/core/utils/text_normalize.dart';
import 'package:medyla/domain/entities/medication.dart';

/// Entrée du catalogue de démonstration utilisé par le wizard d'ajout.
class DemoMedication {
  const DemoMedication({
    required this.name,
    required this.dci,
    required this.dosage,
    required this.form,
    this.route = AdministrationRoute.oral,
  });

  final String name;
  final String dci;
  final String dosage;
  final MedicationForm form;
  final AdministrationRoute route;
}

/// Catalogue démo (recherche instantanée sur le nom ou la DCI).
List<DemoMedication> searchDemoMedications(String query) {
  final meds = demoMedications();
  final normalized = normalizeSearchText(query.trim());
  if (normalized.isEmpty) return meds;
  return meds
      .where(
        (med) =>
            normalizeSearchText(med.name).contains(normalized) ||
            normalizeSearchText(med.dci).contains(normalized),
      )
      .toList();
}

List<DemoMedication> demoMedications() => const [
  DemoMedication(
    name: 'Doliprane 500 mg',
    dci: 'Paracétamol',
    dosage: '500 mg',
    form: MedicationForm.tablet,
  ),
  DemoMedication(
    name: 'Efferalgan 1 g',
    dci: 'Paracétamol',
    dosage: '1 g',
    form: MedicationForm.tablet,
  ),
  DemoMedication(
    name: 'Amoxicilline 1 g',
    dci: 'Amoxicilline',
    dosage: '1 g',
    form: MedicationForm.tablet,
  ),
  DemoMedication(
    name: 'Ibuprofène 200 mg',
    dci: 'Ibuprofène',
    dosage: '200 mg',
    form: MedicationForm.tablet,
  ),
  DemoMedication(
    name: 'Spasfon 80 mg',
    dci: 'Phloroglucinol',
    dosage: '80 mg',
    form: MedicationForm.tablet,
  ),
  DemoMedication(
    name: 'Oméprazole 20 mg',
    dci: 'Oméprazole',
    dosage: '20 mg',
    form: MedicationForm.capsule,
  ),
  DemoMedication(
    name: 'Magnésium 300 mg',
    dci: 'Magnésium',
    dosage: '300 mg',
    form: MedicationForm.capsule,
  ),
  DemoMedication(
    name: 'Ventoline 100 µg',
    dci: 'Salbutamol',
    dosage: '100 µg',
    form: MedicationForm.inhaler,
    route: AdministrationRoute.inhalation,
  ),
  DemoMedication(
    name: 'Biafine 100 ml',
    dci: 'Trolamine',
    dosage: '100 ml',
    form: MedicationForm.liquid,
    route: AdministrationRoute.topical,
  ),
];
