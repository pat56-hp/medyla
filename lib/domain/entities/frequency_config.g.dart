// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frequency_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimeWindow _$TimeWindowFromJson(Map<String, dynamic> json) => _TimeWindow(
  start: const TimeOfDayConverter().fromJson((json['start'] as num).toInt()),
  end: const TimeOfDayConverter().fromJson((json['end'] as num).toInt()),
);

Map<String, dynamic> _$TimeWindowToJson(_TimeWindow instance) =>
    <String, dynamic>{
      'start': const TimeOfDayConverter().toJson(instance.start),
      'end': const TimeOfDayConverter().toJson(instance.end),
    };

FixedHours _$FixedHoursFromJson(Map<String, dynamic> json) => FixedHours(
  times: (json['times'] as List<dynamic>)
      .map((e) => const TimeOfDayConverter().fromJson((e as num).toInt()))
      .toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$FixedHoursToJson(FixedHours instance) =>
    <String, dynamic>{
      'times': instance.times.map(const TimeOfDayConverter().toJson).toList(),
      'runtimeType': instance.$type,
    };

Interval _$IntervalFromJson(Map<String, dynamic> json) => Interval(
  intervalHours: (json['intervalHours'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$IntervalToJson(Interval instance) => <String, dynamic>{
  'intervalHours': instance.intervalHours,
  'runtimeType': instance.$type,
};

Windows _$WindowsFromJson(Map<String, dynamic> json) => Windows(
  windows: (json['windows'] as List<dynamic>)
      .map((e) => TimeWindow.fromJson(e as Map<String, dynamic>))
      .toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WindowsToJson(Windows instance) => <String, dynamic>{
  'windows': instance.windows,
  'runtimeType': instance.$type,
};

SpecificDays _$SpecificDaysFromJson(Map<String, dynamic> json) => SpecificDays(
  days: (json['days'] as List<dynamic>).map((e) => (e as num).toInt()).toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SpecificDaysToJson(SpecificDays instance) =>
    <String, dynamic>{'days': instance.days, 'runtimeType': instance.$type};

Cycle _$CycleFromJson(Map<String, dynamic> json) => Cycle(
  onDays: (json['onDays'] as num).toInt(),
  offDays: (json['offDays'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$CycleToJson(Cycle instance) => <String, dynamic>{
  'onDays': instance.onDays,
  'offDays': instance.offDays,
  'runtimeType': instance.$type,
};

Prn _$PrnFromJson(Map<String, dynamic> json) => Prn(
  maxPerDay: (json['maxPerDay'] as num).toInt(),
  minIntervalHours: (json['minIntervalHours'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$PrnToJson(Prn instance) => <String, dynamic>{
  'maxPerDay': instance.maxPerDay,
  'minIntervalHours': instance.minIntervalHours,
  'runtimeType': instance.$type,
};
