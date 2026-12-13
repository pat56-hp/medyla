// MEDYLA - Use Cases Observance
// Calculs d'observance, métriques de prise, alertes stock

import 'package:medyla/domain/entities/dose_event.dart';
import 'package:medyla/domain/repositories/dose_repository.dart';
import 'package:medyla/domain/repositories/prescription_repository.dart';

/// Résultat d'observance calculé
class AdherenceMetrics {
  AdherenceMetrics({
    required this.totalScheduled,
    required this.totalTaken,
    required this.totalMissed,
    required this.totalSkipped,
    required this.totalPartial,
    required this.rate,
    required this.currentStreak,
    required this.longestStreak,
    required this.averageDelayMinutes,
    required this.scheduledAt,
    required this.windowStart,
    required this.windowEnd,
  });

  final int totalScheduled;
  final int totalTaken;
  final int totalMissed;
  final int totalSkipped;
  final int totalPartial;
  final double rate; // 0..100
  final int currentStreak; // jours consécutifs avec 100%
  final int longestStreak;
  final double averageDelayMinutes; // délai moyen d'encaissement
  final DateTime scheduledAt;
  final DateTime windowStart;
  final DateTime windowEnd;

  bool get isAdherent => rate >= 80;
  String get ratePercent => '${rate.toStringAsFixed(1)}%';
}

/// Utilité : marquer les doses manquées > 24h non acquittées
class MarkMissedDosesUseCase {
  MarkMissedDosesUseCase(this._doseRepo);
  final DoseRepository _doseRepo;

  /// Marque comme `missed` toutes les doses `pending` dont scheduledAt + window < now - 24h
  Future<int> call(String profileId, {int? nowEpochMs}) async {
    final now = nowEpochMs ?? DateTime.now().millisecondsSinceEpoch;

    // Récupérer toutes les doses pending du profil
    final dayStart = DateTime.now().subtract(const Duration(days: 1));
    final windowStart = dayStart.millisecondsSinceEpoch;
    final pending = await _doseRepo.findSchedulesByProfile(
      profileId,
      windowStart: windowStart,
      windowEnd: now,
      status: DoseStatus.pending,
    );

    int marked = 0;
    for (final schedule in pending) {
      // Si la fenêtre de tolérance est dépassée depuis plus de 24h
      final missedThreshold = schedule.scheduledAt +
          const Duration(days: 1).inMilliseconds;
      if (now > missedThreshold) {
        await _doseRepo.updateScheduleStatus(
          schedule.id,
          DoseStatus.missed,
          takenAt: now,
          source: DoseSource.imported,
        );
        marked++;
      }
    }
    return marked;
  }
}

/// Utilité : désactiver occurrences futures d'une prescription arrêtée
class CancelFutureSchedulesUseCase {
  CancelFutureSchedulesUseCase(this._doseRepo);
  final DoseRepository _doseRepo;

  Future<int> call(String prescriptionId, {int? after}) =>
      _doseRepo.deleteFutureSchedules(prescriptionId, after: after);
}

/// Calcule les métriques d'observance pour une prescription sur une fenêtre
class ComputeAdherenceUseCase {
  ComputeAdherenceUseCase(this._doseRepo);
  final DoseRepository _doseRepo;

  Future<AdherenceMetrics> call({
    required String prescriptionId,
    required int windowStartMs,
    required int windowEndMs,
  }) async {
    final scheduled = await _doseRepo.countScheduledByPrescription(
      prescriptionId,
      windowStart: windowStartMs,
      windowEnd: windowEndMs,
    );
    final taken = await _doseRepo.countTakenByPrescription(
      prescriptionId,
      windowStart: windowStartMs,
      windowEnd: windowEndMs,
    );

    // Dérivés
    final logs = await _doseRepo.findLogsByPrescription(prescriptionId);
    final inWindow = logs.where((l) =>
        l.scheduledAt >= windowStartMs && l.scheduledAt <= windowEndMs);

    int missed = 0, skipped = 0, partial = 0;
    double totalDelay = 0;
    int delayCount = 0;

    for (final log in inWindow) {
      switch (log.status) {
        case DoseStatus.missed:
          missed++;
        case DoseStatus.skipped:
          skipped++;
        case DoseStatus.partial:
          partial++;
        case DoseStatus.taken:
        case DoseStatus.pending:
        case DoseStatus.snoozed:
          break;
      }
      if (log.takenAt != null && log.scheduledAt != null) {
        final delay = (log.takenAt - log.scheduledAt) / 60000; // minutes
        if (delay > 0) {
          totalDelay += delay;
          delayCount++;
        }
      }
    }

    final rate = scheduled == 0 ? 0.0 : (taken / scheduled) * 100;

    // Streak : compter jours consécutifs avec taux 100% (simplifié: jours avec au moins une prise et 0 missed)
    // Implémentation complète nécessiterait un jour-par-jour; placeholder cohérent
    final streak = _computeStreak(inWindow.toList());

    return AdherenceMetrics(
      totalScheduled: scheduled,
      totalTaken: taken,
      totalMissed: missed,
      totalSkipped: skipped,
      totalPartial: partial,
      rate: rate,
      currentStreak: streak,
      longestStreak: streak,
      averageDelayMinutes: delayCount == 0 ? 0 : totalDelay / delayCount,
      scheduledAt: DateTime.fromMillisecondsSinceEpoch(windowStartMs),
      windowStart: DateTime.fromMillisecondsSinceEpoch(windowStartMs),
      windowEnd: DateTime.fromMillisecondsSinceEpoch(windowEndMs),
    );
  }

  int _computeStreak(List<DoseLog> logs) {
    // Groupe par jour, vérifie 100% des prises du jour effectuées
    // Implémentation simplifiée pour MVP
    if (logs.isEmpty) return 0;

    final byDay = <String, List<DoseLog>>{};
    for (final log in logs) {
      final day = DateTime.fromMillisecondsSinceEpoch(log.scheduledAt);
      final key = '${day.year}-${day.month}-${day.day}';
      byDay.putIfAbsent(key, () => []).add(log);
    }

    // Nombre de jours consécutifs (à partir d'aujourd'hui en reculant)
    int streak = 0;
    var today = DateTime.now();
    while (true) {
      final key = '${today.year}-${today.month}-${today.day}';
      final dayLogs = byDay[key];
      if (dayLogs == null || dayLogs.isEmpty) break;
      final allTaken = dayLogs.every((l) => l.status == DoseStatus.taken);
      if (!allTaken) break;
      streak++;
      today = today.subtract(const Duration(days: 1));
    }
    return streak;
  }
}

/// Récupère la prochaine dose à prendre pour un profil (écran Aujourd'hui / badge)
class FindNextDoseUseCase {
  FindNextDoseUseCase(this._doseRepo);
  final DoseRepository _doseRepo;

  Future<DoseSchedule?> call(String profileId, {int? after}) =>
      _doseRepo.findNextSchedule(profileId, after: after);
}

/// Compte les prescriptions actives d'un profil (badge traitement en cours)
class CountActivePrescriptionsUseCase {
  CountActivePrescriptionsUseCase(this._prescriptionRepo);
  final PrescriptionRepository _prescriptionRepo;

  Future<int> call(String profileId) =>
      _prescriptionRepo.countActiveByProfile(profileId);
}
