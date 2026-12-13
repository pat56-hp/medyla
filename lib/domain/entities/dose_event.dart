// MEDYLA - Entité DoseEvent
// Unifie DoseSchedule (programmé) et DoseLog (réalisé) pour le planning

import 'package:freezed_annotation/freezed_annotation.dart';

import 'frequency_config.dart';

part 'dose_event.freezed.dart';
part 'dose_event.g.dart';

/// Statut d'une dose programmée
enum DoseStatus {
  pending('pending', 'En attente'),
  taken('taken', 'Prise'),
  missed('missed', 'Manquée'),
  skipped('skipped', 'Sauté'),
  snoozed('snoozed', 'Repoussée'),
  partial('partial', 'Partielle');

  const DoseStatus(this.value, this.label);
  final String value;
  final String label;

  static DoseStatus fromString(String value) {
    return DoseStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DoseStatus.pending,
    );
  }
}

/// Source de l'action (pour traçabilité)
enum DoseSource {
  notification('notification', 'Notification'),
  manual('manual', 'Manuelle'),
  imported('imported', 'Importée');

  const DoseSource(this.value, this.label);
  final String value;
  final String label;

  static DoseSource fromString(String value) {
    return DoseSource.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DoseSource.manual,
    );
  }
}

/// Dose programmée (schedule) — correspond à la table DoseSchedules
@freezed
class DoseSchedule with _$DoseSchedule {
  const factory DoseSchedule({
    required String id,
    required String prescriptionId,
    required int scheduledAt, // epoch ms
    @Default(DoseStatus.pending) DoseStatus status,
    double? actualQuantity,
    String? actualUnit,
    int? takenAt, // epoch ms
    DoseSource? source,
    String? note,
    int? effectRating, // 1-5
    double? latitude,
    double? longitude,
    String? notificationIds, // JSON array
    @Default(false) bool isRecurringInstance,
    String? recurrenceRule,
    required int createdAt,
    required int updatedAt,
  }) = _DoseSchedule;

  factory DoseSchedule.fromJson(Map<String, dynamic> json) =>
      _$DoseScheduleFromJson(json);
}

/// Historique immuable de prise — correspond à la table DoseLogs
@freezed
class DoseLog with _$DoseLog {
  const factory DoseLog({
    required String id,
    required String doseScheduleId,
    required String prescriptionId,
    @Default('self') String profileId,
    required DoseStatus status, // taken, skipped, partial
    required int scheduledAt,
    required int takenAt,
    required double doseQuantity,
    required String doseUnit,
    double? actualQuantity,
    String? actualUnit,
    String? note,
    int? effectRating, // 1-5
    double? latitude,
    double? longitude,
    required DoseSource source,
    required int createdAt,
  }) = _DoseLog;

  factory DoseLog.fromJson(Map<String, dynamic> json) =>
      _$DoseLogFromJson(json);
}

/// Événement de dose unifié pour l'affichage (planning "Aujourd'hui")
@freezed
class DoseEvent with _$DoseEvent {
  const factory DoseEvent({
    required String id,
    required String prescriptionId,
    required String medicationName,
    String? medicationDci,
    required String dosage, // ex: "1 comprimé (500mg)"
    required int scheduledAt,
    @Default(DoseStatus.pending) DoseStatus status,
    int? takenAt,
    DoseSource? source,
    String? note,
    int? effectRating,
    double? latitude,
    double? longitude,
    // Pour affichage prochain prise
    int? nextScheduledAt,
  }) = _DoseEvent;

  factory DoseEvent.fromJson(Map<String, dynamic> json) =>
      _$DoseEventFromJson(json);
}