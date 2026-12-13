// MEDYLA - Moteur de planification pur (calculateOccurrences)
// Fonction pure sans dépendances Flutter - cœur métier testable en isolation

import 'package:flutter/material.dart' show TimeOfDay;

import '../entities/frequency_config.dart';
import '../entities/prescription.dart';

/// Résultat d'une occurrence calculée
class DoseOccurrence {
  const DoseOccurrence({
    required this.scheduledAt,
    required this.doseQuantity,
    required this.doseUnit,
    this.windowStart,
    this.windowEnd,
    this.isInWindow = true,
  });

  /// Timestamp epoch ms (UTC) de l'heure programmée
  final int scheduledAt;

  /// Quantité de dose
  final double doseQuantity;

  /// Unité de dose
  final String doseUnit;

  /// Début de la fenêtre de prise (pour fenêtres/intervalle)
  final int? windowStart;

  /// Fin de la fenêtre de prise
  final int? windowEnd;

  /// Si l'occurrence est dans la fenêtre (pour PRN/cycle)
  final bool isInWindow;

  @override
  String toString() =>
      'DoseOccurrence(scheduledAt: ${DateTime.fromMillisecondsSinceEpoch(scheduledAt)}, '
      'quantity: $doseQuantity $doseUnit, window: $windowStart-$windowEnd)';
}

/// Configuration pour le calcul
class OccurrenceConfig {
  const OccurrenceConfig({
    this.maxOccurrences = 500, // Sécurité anti-boucle infinie
    this.includeEndBoundary = true,
    this.timeZoneOffset =
        0, // Minutes offset from UTC (legacy, préférer IANA via tz database)
  });

  final int maxOccurrences;
  final bool includeEndBoundary;
  final int timeZoneOffset;
}

/// Calcule toutes les occurrences de prise pour une prescription dans une fenêtre temporelle
///
/// **Fonction pure** - aucune dépendance Flutter, testable 100% en Dart VM
///
/// [prescription] La prescription avec sa fréquence et ses dates
/// [windowStart] Début de la fenêtre de recherche (epoch ms UTC)
/// [windowEnd] Fin de la fenêtre de recherche (epoch ms UTC)
/// [config] Configuration optionnelle (max occurrences, boundaries)
///
/// Retourne une liste triée chronologiquement des occurrences
List<DoseOccurrence> calculateOccurrences(
  Prescription prescription,
  int windowStart,
  int windowEnd, {
  OccurrenceConfig config = const OccurrenceConfig(),
}) {
  // Validation
  if (windowStart >= windowEnd) {
    return <DoseOccurrence>[];
  }

  if (!prescription.isActive) {
    return <DoseOccurrence>[];
  }

  // Borner la fenêtre effective aux dates de la prescription
  final effectiveStart = _max(
    windowStart,
    prescription.startDate.millisecondsSinceEpoch,
  );
  final prescriptionEnd = prescription.endDate?.millisecondsSinceEpoch;
  final effectiveEnd = _min(
    windowEnd,
    prescriptionEnd ?? windowEnd,
  );

  if (effectiveStart >= effectiveEnd) {
    return <DoseOccurrence>[];
  }

  // Déléguer selon le type de fréquence
  final frequencyConfig = prescription.frequencyConfig;

  return switch (frequencyConfig) {
    FixedHours(times: final times) => _calculateFixedHours(
      times,
      effectiveStart,
      effectiveEnd,
      prescription.doseQuantity,
      prescription.doseUnit,
      prescription.doseWindow,
      config,
    ),
    Interval(intervalHours: final hours) => _calculateInterval(
      hours,
      effectiveStart,
      effectiveEnd,
      prescription.doseQuantity,
      prescription.doseUnit,
      prescription.doseWindow,
      config,
    ),
    Windows(windows: final windows) => _calculateWindows(
      windows,
      effectiveStart,
      effectiveEnd,
      prescription.doseQuantity,
      prescription.doseUnit,
      prescription.doseWindow,
      config,
    ),
    SpecificDays(days: final days) => _calculateSpecificDays(
      days,
      effectiveStart,
      effectiveEnd,
      prescription.doseQuantity,
      prescription.doseUnit,
      prescription.doseWindow,
      config,
    ),
    Cycle(onDays: final onDays, offDays: final offDays) => _calculateCycle(
      onDays,
      offDays,
      effectiveStart,
      effectiveEnd,
      prescription.startDate.millisecondsSinceEpoch,
      prescription.doseQuantity,
      prescription.doseUnit,
      prescription.doseWindow,
      config,
    ),
    Prn(maxPerDay: final maxPerDay, minIntervalHours: final minInterval) =>
      _calculatePrn(
        maxPerDay,
        minInterval,
        effectiveStart,
        effectiveEnd,
        prescription.doseQuantity,
        prescription.doseUnit,
        config,
      ),
  };
}

/// Calcule pour heures fixes : ex: [08:00, 12:00, 18:00, 22:00]
List<DoseOccurrence> _calculateFixedHours(
  List<TimeOfDay> times,
  int windowStart,
  int windowEnd,
  double doseQuantity,
  String doseUnit,
  DoseWindow doseWindow,
  OccurrenceConfig config,
) {
  if (times.isEmpty) return <DoseOccurrence>[];

  final results = <DoseOccurrence>[];
  final sortedTimes = times.toList()
    ..sort((a, b) => a.toMinutes().compareTo(b.toMinutes()));

  // Premier jour à considérer
  var currentDay = DateTime.fromMillisecondsSinceEpoch(
    windowStart,
    isUtc: true,
  );
  final endDay = DateTime.fromMillisecondsSinceEpoch(windowEnd, isUtc: true);

  while (currentDay.isBefore(endDay) &&
      results.length < config.maxOccurrences) {
    final dayStart = DateTime.utc(
      currentDay.year,
      currentDay.month,
      currentDay.day,
    );

    for (final time in sortedTimes) {
      final scheduledAt = dayStart
          .add(Duration(hours: time.hour, minutes: time.minute))
          .millisecondsSinceEpoch;

      if (scheduledAt < windowStart) continue;
      if (scheduledAt > windowEnd && !config.includeEndBoundary) continue;
      if (scheduledAt > windowEnd && config.includeEndBoundary) break;

      results.add(
        DoseOccurrence(
          scheduledAt: scheduledAt,
          doseQuantity: doseQuantity,
          doseUnit: doseUnit,
          windowStart: scheduledAt - doseWindow.beforeMinutes * 60 * 1000,
          windowEnd: scheduledAt + doseWindow.afterMinutes * 60 * 1000,
        ),
      );

      if (results.length >= config.maxOccurrences) break;
    }

    currentDay = currentDay.add(const Duration(days: 1));
  }

  return results;
}

/// Calcule pour intervalle régulier : ex: toutes les 6h
List<DoseOccurrence> _calculateInterval(
  int intervalHours,
  int windowStart,
  int windowEnd,
  double doseQuantity,
  String doseUnit,
  DoseWindow doseWindow,
  OccurrenceConfig config,
) {
  if (intervalHours <= 0) return <DoseOccurrence>[];

  final results = <DoseOccurrence>[];
  final intervalMs = intervalHours * 60 * 60 * 1000;

  // Premier point d'ancrage : minuit UTC du jour de windowStart
  final anchor = DateTime.fromMillisecondsSinceEpoch(windowStart, isUtc: true);
  final dayStart = DateTime.utc(
    anchor.year,
    anchor.month,
    anchor.day,
  ).millisecondsSinceEpoch;

  // Trouver la première occurrence >= windowStart
  var current = dayStart;
  while (current < windowStart) {
    current += intervalMs;
  }

  while (current <= windowEnd && results.length < config.maxOccurrences) {
    if (current >= windowStart) {
      results.add(
        DoseOccurrence(
          scheduledAt: current,
          doseQuantity: doseQuantity,
          doseUnit: doseUnit,
          windowStart: current - doseWindow.beforeMinutes * 60 * 1000,
          windowEnd: current + doseWindow.afterMinutes * 60 * 1000,
        ),
      );
    }
    current += intervalMs;
  }

  return results;
}

/// Calcule pour fenêtres horaires : ex: [08:00-10:00, 14:00-16:00, 20:00-22:00]
/// Génère une occurrence au MILIEU de chaque fenêtre
List<DoseOccurrence> _calculateWindows(
  List<TimeWindow> windows,
  int windowStart,
  int windowEnd,
  double doseQuantity,
  String doseUnit,
  DoseWindow doseWindow,
  OccurrenceConfig config,
) {
  if (windows.isEmpty) return <DoseOccurrence>[];

  final results = <DoseOccurrence>[];
  final sortedWindows = windows.toList()
    ..sort((a, b) => a.start.toMinutes().compareTo(b.start.toMinutes()));

  var currentDay = DateTime.fromMillisecondsSinceEpoch(
    windowStart,
    isUtc: true,
  );
  final endDay = DateTime.fromMillisecondsSinceEpoch(windowEnd, isUtc: true);

  while (currentDay.isBefore(endDay) &&
      results.length < config.maxOccurrences) {
    final dayStart = DateTime.utc(
      currentDay.year,
      currentDay.month,
      currentDay.day,
    );

    for (final window in sortedWindows) {
      final startMinutes = window.start.toMinutes();
      final endMinutes = window.end.toMinutes();

      if (endMinutes <= startMinutes) continue; // Fenêtre invalide

      // Prendre le milieu de la fenêtre
      final midMinutes = startMinutes + (endMinutes - startMinutes) ~/ 2;
      final midHour = midMinutes ~/ 60;
      final midMinute = midMinutes % 60;

      final scheduledAt = dayStart
          .add(Duration(hours: midHour, minutes: midMinute))
          .millisecondsSinceEpoch;

      if (scheduledAt < windowStart) continue;
      if (scheduledAt > windowEnd && !config.includeEndBoundary) continue;
      if (scheduledAt > windowEnd && config.includeEndBoundary) break;

      final windowStartMs = dayStart
          .add(Duration(minutes: startMinutes))
          .millisecondsSinceEpoch;
      final windowEndMs = dayStart
          .add(Duration(minutes: endMinutes))
          .millisecondsSinceEpoch;

      results.add(
        DoseOccurrence(
          scheduledAt: scheduledAt,
          doseQuantity: doseQuantity,
          doseUnit: doseUnit,
          windowStart: windowStartMs,
          windowEnd: windowEndMs,
        ),
      );

      if (results.length >= config.maxOccurrences) break;
    }

    currentDay = currentDay.add(const Duration(days: 1));
  }

  return results;
}

/// Calcule pour jours spécifiques : ex: [1, 3, 5] = Lundi, Mercredi, Vendredi
/// Génère une occurrence à 09:00 par défaut (configurable via doseWindow ?)
List<DoseOccurrence> _calculateSpecificDays(
  List<int> days,
  int windowStart,
  int windowEnd,
  double doseQuantity,
  String doseUnit,
  DoseWindow doseWindow,
  OccurrenceConfig config,
) {
  if (days.isEmpty) return <DoseOccurrence>[];

  // Normaliser jours : 1=Lundi...7=Dimanche → Dart: 1=Lundi...7=Dimanche (identique)
  final validDays = days.where((d) => d >= 1 && d <= 7).toSet();
  if (validDays.isEmpty) return <DoseOccurrence>[];

  final results = <DoseOccurrence>[];
  // Heuristique : 09:00 par défaut pour jours spécifiques sans heure précise
  const defaultHour = 9;
  const defaultMinute = 0;

  var currentDay = DateTime.fromMillisecondsSinceEpoch(
    windowStart,
    isUtc: true,
  );
  final endDay = DateTime.fromMillisecondsSinceEpoch(windowEnd, isUtc: true);

  while (currentDay.isBefore(endDay) &&
      results.length < config.maxOccurrences) {
    // Dart weekday: 1=Lundi...7=Dimanche
    if (validDays.contains(currentDay.weekday)) {
      final scheduledAt = DateTime.utc(
        currentDay.year,
        currentDay.month,
        currentDay.day,
        defaultHour,
        defaultMinute,
      ).millisecondsSinceEpoch;

      if (scheduledAt >= windowStart &&
          (scheduledAt <= windowEnd ||
              (scheduledAt == windowEnd && config.includeEndBoundary))) {
        results.add(
          DoseOccurrence(
            scheduledAt: scheduledAt,
            doseQuantity: doseQuantity,
            doseUnit: doseUnit,
            windowStart: scheduledAt - doseWindow.beforeMinutes * 60 * 1000,
            windowEnd: scheduledAt + doseWindow.afterMinutes * 60 * 1000,
          ),
        );
      }
    }

    currentDay = currentDay.add(const Duration(days: 1));
  }

  return results;
}

/// Calcule pour cycle : ex: 3 jours on / 4 jours off
/// Les jours "on" commencent à la startDate de la prescription
List<DoseOccurrence> _calculateCycle(
  int onDays,
  int offDays,
  int windowStart,
  int windowEnd,
  int prescriptionStartMs,
  double doseQuantity,
  String doseUnit,
  DoseWindow doseWindow,
  OccurrenceConfig config,
) {
  if (onDays <= 0 || offDays <= 0) return <DoseOccurrence>[];

  final results = <DoseOccurrence>[];
  final cycleDays = onDays + offDays;
  // Heuristique : 09:00 par défaut pour cycles
  const defaultHour = 9;
  const defaultMinute = 0;

  final prescriptionStart = DateTime.fromMillisecondsSinceEpoch(
    prescriptionStartMs,
    isUtc: true,
  );
  final cycleStartDay = DateTime.utc(
    prescriptionStart.year,
    prescriptionStart.month,
    prescriptionStart.day,
  );

  var currentDay = DateTime.fromMillisecondsSinceEpoch(
    windowStart,
    isUtc: true,
  );
  final endDay = DateTime.fromMillisecondsSinceEpoch(windowEnd, isUtc: true);

  while (currentDay.isBefore(endDay) &&
      results.length < config.maxOccurrences) {
    // Calculer le jour relatif dans le cycle
    final daysSinceCycleStart = currentDay.difference(cycleStartDay).inDays;

    if (daysSinceCycleStart >= 0) {
      final dayInCycle = daysSinceCycleStart % cycleDays;

      if (dayInCycle < onDays) {
        // Jour "on" : générer une occurrence
        final scheduledAt = DateTime.utc(
          currentDay.year,
          currentDay.month,
          currentDay.day,
          defaultHour,
          defaultMinute,
        ).millisecondsSinceEpoch;

        if (scheduledAt >= windowStart &&
            (scheduledAt <= windowEnd ||
                (scheduledAt == windowEnd && config.includeEndBoundary))) {
          results.add(
            DoseOccurrence(
              scheduledAt: scheduledAt,
              doseQuantity: doseQuantity,
              doseUnit: doseUnit,
              windowStart: scheduledAt - doseWindow.beforeMinutes * 60 * 1000,
              windowEnd: scheduledAt + doseWindow.afterMinutes * 60 * 1000,
              isInWindow: true,
            ),
          );
        }
      }
    }

    currentDay = currentDay.add(const Duration(days: 1));
  }

  return results;
}

/// Calcule pour PRN (au besoin) : max par jour + intervalle minimum
/// PRN ne génère PAS d'occurrences programmées - retourne liste vide
/// Les prises PRN sont créées manuellement par l'utilisateur
/// Cette fonction existe pour compléter l'interface mais retourne toujours []
List<DoseOccurrence> _calculatePrn(
  int maxPerDay,
  int minIntervalHours,
  int windowStart,
  int windowEnd,
  double doseQuantity,
  String doseUnit,
  OccurrenceConfig config,
) {
  // PRN = "pro re nata" (au besoin) : pas de planification automatique
  // L'utilisateur déclenche manuellement les prises
  // On retourne une liste vide pour le planning
  return <DoseOccurrence>[];
}

/// Utilitaires
int _max(int a, int b) => a > b ? a : b;
int _min(int a, int b) => a < b ? a : b;

/// Extension pour accéder à TimeOfDay (import flutter/material.dart requis)
/// Note: TimeOfDay est dans flutter/material.dart - on suppose l'import dans frequency_config.dart
