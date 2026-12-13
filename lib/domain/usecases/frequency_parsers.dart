// MEDYLA - Parsers et validateurs pour FrequencyConfig
// Fonctions pures pour parsing/validation depuis UI, JSON, texte libre

import 'package:flutter/material.dart' show TimeOfDay;

import '../entities/frequency_config.dart';

/// Résultat de parsing avec succès/échec
sealed class ParseResult<T> {
  const ParseResult();

  T? get value => switch (this) {
    ParseSuccess(value: final v) => v,
    ParseFailure() => null,
  };

  String? get error => switch (this) {
    ParseFailure(error: final e) => e,
    ParseSuccess() => null,
  };

  bool get isSuccess => this is ParseSuccess<T>;
  bool get isFailure => this is ParseFailure<T>;
}

class ParseSuccess<T> extends ParseResult<T> {
  const ParseSuccess(this.value);
  final T value;
}

class ParseFailure<T> extends ParseResult<T> {
  const ParseFailure(this.error);
  final String error;
}

/// Parse une chaîne "HH:MM" vers TimeOfDay
ParseResult<TimeOfDay> parseTimeOfDay(String input) {
  final trimmed = input.trim();
  final regex = RegExp(r'^(\d{1,2}):(\d{2})$');
  final match = regex.firstMatch(trimmed);

  if (match == null) {
    return const ParseFailure('Format invalide. Utilisez HH:MM (ex: 08:30)');
  }

  final hour = int.tryParse(match.group(1)!) ?? 0;
  final minute = int.tryParse(match.group(2)!) ?? 0;

  if (hour < 0 || hour > 23) {
    return const ParseFailure('Heure invalide (0-23)');
  }
  if (minute < 0 || minute > 59) {
    return const ParseFailure('Minute invalide (0-59)');
  }

  return ParseSuccess(TimeOfDay(hour: hour, minute: minute));
}

/// Parse une liste de temps "HH:MM, HH:MM, ..."
ParseResult<List<TimeOfDay>> parseTimeList(String input) {
  final parts = input
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  if (parts.isEmpty) {
    return const ParseFailure('Au moins un horaire requis');
  }

  final results = <TimeOfDay>[];
  final seen = <int>{};

  for (final part in parts) {
    final parsed = parseTimeOfDay(part);
    if (parsed.isFailure) {
      return ParseFailure('Horaire invalide "$part": ${parsed.error}');
    }
    final minutes = parsed.value!.toMinutes();
    if (seen.contains(minutes)) {
      return ParseFailure('Horaire en double: $part');
    }
    seen.add(minutes);
    results.add(parsed.value!);
  }

  // Trier par ordre chronologique
  results.sort((a, b) => a.toMinutes().compareTo(b.toMinutes()));
  return ParseSuccess(results);
}

/// Parse une fenêtre "HH:MM-HH:MM" ou "HH:MM - HH:MM"
ParseResult<TimeWindow> parseTimeWindow(String input) {
  final trimmed = input.trim();
  final regex = RegExp(r'^(\d{1,2}:\d{2})\s*-\s*(\d{1,2}:\d{2})$');
  final match = regex.firstMatch(trimmed);

  if (match == null) {
    return const ParseFailure(
      'Format invalide. Utilisez HH:MM-HH:MM (ex: 08:00-10:00)',
    );
  }

  final startParse = parseTimeOfDay(match.group(1)!);
  if (startParse.isFailure) {
    return ParseFailure('Début invalide: ${startParse.error}');
  }

  final endParse = parseTimeOfDay(match.group(2)!);
  if (endParse.isFailure) {
    return ParseFailure('Fin invalide: ${endParse.error}');
  }

  final start = startParse.value!;
  final end = endParse.value!;

  if (start.toMinutes() >= end.toMinutes()) {
    return const ParseFailure('La fin doit être après le début');
  }

  return ParseSuccess(TimeWindow(start: start, end: end));
}

/// Parse une liste de fenêtres "HH:MM-HH:MM, HH:MM-HH:MM, ..."
ParseResult<List<TimeWindow>> parseTimeWindowList(String input) {
  final parts = input
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  if (parts.isEmpty) {
    return const ParseFailure('Au moins une fenêtre requise');
  }

  final results = <TimeWindow>[];
  for (final part in parts) {
    final parsed = parseTimeWindow(part);
    if (parsed.isFailure) {
      return ParseFailure('Fenêtre invalide "$part": ${parsed.error}');
    }
    results.add(parsed.value!);
  }

  // Trier par heure de début
  results.sort((a, b) => a.start.toMinutes().compareTo(b.start.toMinutes()));

  // Vérifier chevauchements
  for (var i = 1; i < results.length; i++) {
    if (results[i - 1].end.toMinutes() > results[i].start.toMinutes()) {
      return const ParseFailure('Les fenêtres ne doivent pas se chevaucher');
    }
  }

  return ParseSuccess(results);
}

/// Parse jours "1,3,5" ou "lundi,mercredi,vendredi" (1=Lundi...7=Dimanche)
ParseResult<List<int>> parseDays(String input) {
  final dayNames = {
    'lundi': 1,
    'lu': 1,
    'mon': 1,
    'mardi': 2,
    'ma': 2,
    'tue': 2,
    'mercredi': 3,
    'me': 3,
    'wed': 3,
    'jeudi': 4,
    'je': 4,
    'thu': 4,
    'vendredi': 5,
    've': 5,
    'fri': 5,
    'samedi': 6,
    'sa': 6,
    'sat': 6,
    'dimanche': 7,
    'di': 7,
    'sun': 7,
  };

  final parts = input
      .split(',')
      .map((s) => s.trim().toLowerCase())
      .where((s) => s.isNotEmpty)
      .toList();

  if (parts.isEmpty) {
    return const ParseFailure('Au moins un jour requis');
  }

  final results = <int>{};
  for (final part in parts) {
    final day = int.tryParse(part) ?? dayNames[part];
    if (day == null || day < 1 || day > 7) {
      return ParseFailure('Jour invalide: $part (1-7 ou nom du jour)');
    }
    results.add(day);
  }

  return ParseSuccess(results.toList()..sort());
}

/// Parse intervalle "6h", "6 heures", "6"
ParseResult<int> parseIntervalHours(String input) {
  final trimmed = input
      .trim()
      .toLowerCase()
      .replaceAll('heures', 'h')
      .replaceAll('heure', 'h')
      .replaceAll('h', '');
  final value = int.tryParse(trimmed);

  if (value == null || value <= 0) {
    return const ParseFailure('Intervalle invalide (entier positif, ex: 6)');
  }
  if (value > 24) {
    return const ParseFailure('Intervalle max 24h');
  }
  if (24 % value != 0) {
    return const ParseFailure(
      'L\'intervalle doit diviser 24h (1,2,3,4,6,8,12,24)',
    );
  }

  return ParseSuccess(value);
}

/// Parse cycle "3/4" ou "3 jours on / 4 jours off"
ParseResult<(int onDays, int offDays)> parseCycle(String input) {
  final trimmed = input.trim().toLowerCase();
  final regex = RegExp(r'^(\d+)\s*[/\-]\s*(\d+)$');
  final match = regex.firstMatch(trimmed);

  if (match == null) {
    return const ParseFailure(
      'Format invalide. Utilisez "3/4" pour 3j on / 4j off',
    );
  }

  final onDays = int.tryParse(match.group(1)!) ?? 0;
  final offDays = int.tryParse(match.group(2)!) ?? 0;

  if (onDays <= 0 || offDays <= 0) {
    return const ParseFailure('Jours on/off doivent être > 0');
  }
  if (onDays > 30 || offDays > 30) {
    return const ParseFailure('Cycle max 30 jours');
  }

  return ParseSuccess((onDays, offDays));
}

/// Parse PRN "max 4/jour, min 4h" ou "4 par jour, 4h d'intervalle"
ParseResult<(int maxPerDay, int minIntervalHours)> parsePrn(String input) {
  final trimmed = input.trim().toLowerCase();

  // Patterns: "4/jour 4h", "max 4 par jour min 4h", "4 par jour, 4h"
  int? maxPerDay;
  int? minInterval;

  // Chercher max par jour
  final maxRegex = RegExp(
    r'(?:max\s*)?(\d+)\s*(?:/jour|par\s*jour|par\s*journée)',
  );
  final maxMatch = maxRegex.firstMatch(trimmed);
  if (maxMatch != null) {
    maxPerDay = int.tryParse(maxMatch.group(1)!);
  }

  // Chercher intervalle min
  final intervalRegex = RegExp(r'(?:min\s*)?(\d+)\s*h');
  final intervalMatch = intervalRegex.firstMatch(trimmed);
  if (intervalMatch != null) {
    minInterval = int.tryParse(intervalMatch.group(1)!);
  }

  if (maxPerDay == null || minInterval == null) {
    return const ParseFailure(
      'Format invalide. Ex: "4/jour 4h" ou "max 4 par jour min 4h"',
    );
  }

  if (maxPerDay <= 0 || maxPerDay > 24) {
    return const ParseFailure('Max par jour invalide (1-24)');
  }
  if (minInterval <= 0 || minInterval > 24) {
    return const ParseFailure('Intervalle min invalide (1-24h)');
  }
  if (minInterval * maxPerDay > 24) {
    return ParseFailure(
      'Impossible: $maxPerDay prises x ${minInterval}h > 24h',
    );
  }

  return ParseSuccess((maxPerDay, minInterval));
}

/// Valide une FrequencyConfig complète
ParseResult<FrequencyConfig> validateFrequencyConfig(FrequencyConfig config) {
  return switch (config) {
    FixedHours(times: final times) =>
      times.isEmpty
          ? const ParseFailure('Au moins un horaire requis pour heures fixes')
          : ParseSuccess(config),
    Interval(intervalHours: final hours) =>
      hours <= 0 || hours > 24 || 24 % hours != 0
          ? const ParseFailure(
              'Intervalle invalide (doit diviser 24h: 1,2,3,4,6,8,12,24)',
            )
          : ParseSuccess(config),
    Windows(windows: final windows) =>
      windows.isEmpty
          ? const ParseFailure('Au moins une fenêtre requise')
          : windows.any((w) => w.start.toMinutes() >= w.end.toMinutes())
          ? const ParseFailure('Fenêtres invalides (fin après début)')
          : _checkOverlapping(windows)
          ? const ParseFailure('Fenêtres ne doivent pas se chevaucher')
          : ParseSuccess(config),
    SpecificDays(days: final days) =>
      days.isEmpty
          ? const ParseFailure('Au moins un jour requis')
          : days.any((d) => d < 1 || d > 7)
          ? const ParseFailure('Jours invalides (1-7)')
          : ParseSuccess(config),
    Cycle(onDays: final on, offDays: final off) =>
      on <= 0 || off <= 0
          ? const ParseFailure('Jours on/off doivent être > 0')
          : ParseSuccess(config),
    Prn(maxPerDay: final max, minIntervalHours: final min) =>
      max <= 0 || max > 24
          ? const ParseFailure('Max par jour invalide (1-24)')
          : min <= 0 || min > 24
          ? const ParseFailure('Intervalle min invalide (1-24h)')
          : max * min > 24
          ? ParseFailure('Impossible: $max prises x ${min}h > 24h')
          : ParseSuccess(config),
  };
}

bool _checkOverlapping(List<TimeWindow> windows) {
  final sorted = windows.toList()
    ..sort((a, b) => a.start.toMinutes().compareTo(b.start.toMinutes()));
  for (var i = 1; i < sorted.length; i++) {
    if (sorted[i - 1].end.toMinutes() > sorted[i].start.toMinutes()) {
      return true;
    }
  }
  return false;
}

/// Description lisible d'une FrequencyConfig (pour UI)
String describeFrequencyConfig(FrequencyConfig config, {String locale = 'fr'}) {
  return switch (config) {
    FixedHours(times: final times) =>
      locale == 'fr'
          ? 'Heures fixes: ${times.map((t) => _formatTime(t, locale)).join(', ')}'
          : 'Fixed hours: ${times.map((t) => _formatTime(t, locale)).join(', ')}',
    Interval(intervalHours: final h) =>
      locale == 'fr' ? 'Toutes les ${h}h' : 'Every ${h}h',
    Windows(windows: final windows) =>
      locale == 'fr'
          ? 'Fenêtres: ${windows.map((w) => '${_formatTime(w.start, locale)}-${_formatTime(w.end, locale)}').join(', ')}'
          : 'Windows: ${windows.map((w) => '${_formatTime(w.start, locale)}-${_formatTime(w.end, locale)}').join(', ')}',
    SpecificDays(days: final days) =>
      locale == 'fr'
          ? 'Jours: ${days.map((d) => _dayName(d, locale)).join(', ')}'
          : 'Days: ${days.map((d) => _dayName(d, locale)).join(', ')}',
    Cycle(onDays: final on, offDays: final off) =>
      locale == 'fr'
          ? '$on jours prise / $off jours arrêt'
          : '$on days on / $off days off',
    Prn(maxPerDay: final max, minIntervalHours: final min) =>
      locale == 'fr'
          ? 'Au besoin: max $max/jour, min ${min}h d\'intervalle'
          : 'PRN: max $max/day, min ${min}h interval',
  };
}

String _formatTime(TimeOfDay t, String locale) {
  final h = t.hour.toString().padLeft(2, '0');
  final m = t.minute.toString().padLeft(2, '0');
  return '$h:$m';
}

String _dayName(int day, String locale) {
  const fr = [
    '',
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
    'Dimanche',
  ];
  const en = [
    '',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  return (locale == 'fr' ? fr : en)[day];
}

/// Crée une FrequencyConfig par défaut selon le type
FrequencyConfig createDefaultFrequencyConfig(FrequencyType type) {
  return switch (type) {
    FrequencyType.fixedHours => const FrequencyConfig.fixedHours(
      times: [
        TimeOfDay(hour: 8, minute: 0),
        TimeOfDay(hour: 12, minute: 0),
        TimeOfDay(hour: 18, minute: 0),
        TimeOfDay(hour: 22, minute: 0),
      ],
    ),
    FrequencyType.interval => const FrequencyConfig.interval(intervalHours: 6),
    FrequencyType.windows => const FrequencyConfig.windows(
      windows: [
        TimeWindow(
          start: TimeOfDay(hour: 8, minute: 0),
          end: TimeOfDay(hour: 10, minute: 0),
        ),
        TimeWindow(
          start: TimeOfDay(hour: 14, minute: 0),
          end: TimeOfDay(hour: 16, minute: 0),
        ),
        TimeWindow(
          start: TimeOfDay(hour: 20, minute: 0),
          end: TimeOfDay(hour: 22, minute: 0),
        ),
      ],
    ),
    FrequencyType.specificDays => const FrequencyConfig.specificDays(
      days: [1, 2, 3, 4, 5],
    ), // Lun-Ven
    FrequencyType.cycle => const FrequencyConfig.cycle(onDays: 3, offDays: 4),
    FrequencyType.prn => const FrequencyConfig.prn(
      maxPerDay: 4,
      minIntervalHours: 4,
    ),
  };
}
