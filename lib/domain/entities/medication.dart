// MEDYLA - Entité Médicament
// Alignée sur la table Drift `Medications`

import 'package:freezed_annotation/freezed_annotation.dart';

part 'medication.freezed.dart';
part 'medication.g.dart';

/// Forme posologique (tablette, capsule, etc.)
enum MedicationForm {
  tablet('tablet', 'Comprimé'),
  capsule('capsule', 'Gélule'),
  liquid('liquid', 'Liquide'),
  syrup('syrup', 'Sirop'),
  injection('injection', 'Injection'),
  patch('patch', 'Patch'),
  inhaler('inhaler', 'Inhalateur'),
  suppository('suppository', 'Suppositoire'),
  other('other', 'Autre');

  const MedicationForm(this.value, this.label);
  final String value;
  final String label;

  static MedicationForm fromString(String value) {
    return MedicationForm.values.firstWhere(
      (e) => e.value == value,
      orElse: () => MedicationForm.tablet,
    );
  }
}

/// Voie d'administration (oral, topical, etc.)
enum AdministrationRoute {
  oral('oral', 'Orale'),
  sublingual('sublingual', 'Sublinguale'),
  topical('topical', 'Topique / Cutanée'),
  inhalation('inhalation', 'Inhalation'),
  rectal('rectal', 'Rectale'),
  vaginal('vaginal', 'Vaginale'),
  intramuscular('intramuscular', 'Intramusculaire'),
  intravenous('intravenous', 'Intraveineuse'),
  subcutaneous('subcutaneous', 'Sous-cutanée'),
  other('other', 'Autre');

  const AdministrationRoute(this.value, this.label);
  final String value;
  final String label;

  static AdministrationRoute fromString(String value) {
    return AdministrationRoute.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AdministrationRoute.oral,
    );
  }
}

/// Entité Médicament (immutable, alignée sur Drift Medications)
@freezed
sealed class Medication with _$Medication {
  const factory Medication({
    required String id, // UUID
    required String name, // Nom commercial
    required String dci, // Dénomination commune internationale (INN)
    required String dosage, // ex: "500mg", "10mL"
    required MedicationForm form,
    @Default(AdministrationRoute.oral) AdministrationRoute route,
    String? cipCode, // Code CIP / EAN13 (scan)
    String? atcCode, // Classification ATC
    String? manufacturer,
    @Default(false) bool isPrescriptionOnly,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Medication;

  factory Medication.fromJson(Map<String, dynamic> json) =>
      _$MedicationFromJson(json);
}
