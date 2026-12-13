// MEDYLA - Entité Prescription
// Alignée sur la table Drift `Prescriptions` + snapshot immuable du médicament

import 'package:freezed_annotation/freezed_annotation.dart';

import 'frequency_config.dart';

part 'prescription.freezed.dart';
part 'prescription.g.dart';

/// Priorité de la prescription
enum PrescriptionPriority {
  normal('normal', 1),
  important('important', 2),
  critical('critical', 3);

  const PrescriptionPriority(this.value, this.level);
  final String value;
  final int level;

  static PrescriptionPriority fromInt(int level) {
    return PrescriptionPriority.values.firstWhere(
      (e) => e.level == level,
      orElse: () => PrescriptionPriority.normal,
    );
  }
}

/// Fenêtre de prise (tolérance avant/après l'heure programmée)
@freezed
abstract class DoseWindow with _$DoseWindow {
  const factory DoseWindow({
    @Default(30) int beforeMinutes,
    @Default(60) int afterMinutes,
  }) = _DoseWindow;

  factory DoseWindow.fromJson(Map<String, dynamic> json) =>
      _$DoseWindowFromJson(json);
}

/// Entité Prescription (immutable)
/// Inclut un snapshot immuable du médicament au moment de la création
@freezed
sealed class Prescription with _$Prescription {
  const factory Prescription({
    required String id,
    @Default('self') String profileId,
    required String medicationId,
    required String medicationName,
    String? medicationDci,
    required String medicationDosage,
    required String medicationForm,
    @Default('oral') String medicationRoute,
    @Default(1.0) double doseQuantity,
    required String doseUnit,
    required FrequencyConfig frequencyConfig,
    @Default(DoseWindow()) DoseWindow doseWindow,
    required DateTime startDate,
    DateTime? endDate,
    String? instructions,
    @Default(PrescriptionPriority.normal) PrescriptionPriority priority,
    @Default(true) bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Prescription;

  factory Prescription.fromJson(Map<String, dynamic> json) =>
      _$PrescriptionFromJson(json);
}
