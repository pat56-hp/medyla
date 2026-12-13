// MEDYLA - Repository Interface Doses
// Contrat pour la persistance des occurrences et logs de prise

import '../entities/dose_event.dart';

abstract class DoseRepository {
  // ============ DoseSchedules (Programmées) ============

  /// Créer une dose programmée
  Future<DoseSchedule> createSchedule(DoseSchedule schedule);

  /// Créer en lot (pour planification 30j)
  Future<List<DoseSchedule>> createSchedulesBatch(List<DoseSchedule> schedules);

  /// Trouver par ID
  Future<DoseSchedule?> findScheduleById(String id);

  /// Lister pour une prescription dans une fenêtre
  Future<List<DoseSchedule>> findSchedulesByPrescription(
    String prescriptionId, {
    int? windowStart,
    int? windowEnd,
    DoseStatus? status,
    int limit = 500,
    int offset = 0,
  });

  /// Lister toutes les doses d'un profil dans une fenêtre (écran Aujourd'hui)
  Future<List<DoseSchedule>> findSchedulesByProfile(
    String profileId, {
    required int windowStart,
    required int windowEnd,
    DoseStatus? status,
    int limit = 500,
  });

  /// Prochaine dose à venir pour un profil
  Future<DoseSchedule?> findNextSchedule(String profileId, {int? after});

  /// Mettre à jour statut/métadonnées d'une dose
  Future<DoseSchedule> updateSchedule(DoseSchedule schedule);

  /// Mettre à jour statut seulement (optimiste)
  Future<void> updateScheduleStatus(
    String id,
    DoseStatus status, {
    int? takenAt,
    double? actualQuantity,
    String? actualUnit,
    DoseSource? source,
    String? note,
    int? effectRating,
  });

  /// Supprimer doses futures d'une prescription (modification/arrêt)
  Future<int> deleteFutureSchedules(String prescriptionId, {int? after});

  /// Stream doses du jour pour un profil
  Stream<List<DoseSchedule>> watchSchedulesByProfile(
    String profileId, {
    required int windowStart,
    required int windowEnd,
  });

  // ============ DoseLogs (Historique immuable) ============

  /// Créer un log de prise
  Future<DoseLog> createLog(DoseLog log);

  /// Trouver logs pour une prescription
  Future<List<DoseLog>> findLogsByPrescription(
    String prescriptionId, {
    int limit = 200,
    int offset = 0,
  });

  /// Trouver logs pour un profil dans une fenêtre
  Future<List<DoseLog>> findLogsByProfile(
    String profileId, {
    required int windowStart,
    required int windowEnd,
    int limit = 500,
  });

  /// Compter prises effectives (taken + partial) pour observance
  Future<int> countTakenByPrescription(
    String prescriptionId, {
    required int windowStart,
    required int windowEnd,
  });

  /// Compter doses programmées pour observance
  Future<int> countScheduledByPrescription(
    String prescriptionId, {
    required int windowStart,
    required int windowEnd,
  });

  /// Stream logs récents
  Stream<List<DoseLog>> watchRecentLogs(String profileId, {int limit = 50});
}
