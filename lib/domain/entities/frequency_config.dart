// MEDYLA - Configuration de fréquence (Sealed Class)
// Types de fréquence supportés : fixed_hours, interval, windows, specific_days, cycle, prn

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'frequency_config.freezed.dart';
part 'frequency_config.g.dart';

/// JsonConverter pour TimeOfDay (minutes depuis minuit)
class TimeOfDayConverter implements JsonConverter<TimeOfDay, int> {
  const TimeOfDayConverter();

  @override
  TimeOfDay fromJson(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return TimeOfDay(hour: h, minute: m);
  }

  @override
  int toJson(TimeOfDay time) => time.hour * 60 + time.minute;
}

/// Fenêtre horaire pour le type 'windows'
@freezed
sealed class TimeWindow with _$TimeWindow {
  const factory TimeWindow({
    @TimeOfDayConverter() required TimeOfDay start,
    @TimeOfDayConverter() required TimeOfDay end,
  }) = _TimeWindow;

  factory TimeWindow.fromJson(Map<String, dynamic> json) =>
      _$TimeWindowFromJson(json);
}

/// Configuration de fréquence - Sealed class pour union types
@freezed
sealed class FrequencyConfig with _$FrequencyConfig {
  /// Heures fixes : ex: [08:00, 12:00, 18:00, 22:00]
  const factory FrequencyConfig.fixedHours({
    @TimeOfDayConverter() required List<TimeOfDay> times,
  }) = FixedHours;

  /// Intervalle régulier : ex: toutes les 6h
  const factory FrequencyConfig.interval({
    required int intervalHours,
  }) = Interval;

  /// Fenêtres horaires : ex: [08:00-10:00, 14:00-16:00, 20:00-22:00]
  const factory FrequencyConfig.windows({
    required List<TimeWindow> windows,
  }) = Windows;

  /// Jours spécifiques : ex: [1, 3, 5] = Lundi, Mercredi, Vendredi
  const factory FrequencyConfig.specificDays({
    required List<int> days, // 1=Lundi ... 7=Dimanche
  }) = SpecificDays;

  /// Cycle : ex: 3 jours on / 4 jours off
  const factory FrequencyConfig.cycle({
    required int onDays,
    required int offDays,
  }) = Cycle;

  /// PRN (au besoin) : max par jour + intervalle minimum
  const factory FrequencyConfig.prn({
    required int maxPerDay,
    required int minIntervalHours,
  }) = Prn;

  factory FrequencyConfig.fromJson(Map<String, dynamic> json) =>
      _$FrequencyConfigFromJson(json);
}

/// Type de fréquence (pour sérialisation/DB)
enum FrequencyType {
  fixedHours('fixed_hours'),
  interval('interval'),
  windows('windows'),
  specificDays('specific_days'),
  cycle('cycle'),
  prn('prn');

  const FrequencyType(this.value);
  final String value;

  static FrequencyType fromString(String value) {
    return FrequencyType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => FrequencyType.fixedHours,
    );
  }
}

/// Extension pour convertir TimeOfDay vers/from JSON (epoch minutes depuis minuit)
extension TimeOfDayJson on TimeOfDay {
  int toMinutes() => hour * 60 + minute;

  static TimeOfDay fromMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return TimeOfDay(hour: h, minute: m);
  }
}
