// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dose_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DoseSchedule _$DoseScheduleFromJson(Map<String, dynamic> json) =>
    _DoseSchedule(
      id: json['id'] as String,
      prescriptionId: json['prescriptionId'] as String,
      scheduledAt: (json['scheduledAt'] as num).toInt(),
      status:
          $enumDecodeNullable(_$DoseStatusEnumMap, json['status']) ??
          DoseStatus.pending,
      actualQuantity: (json['actualQuantity'] as num?)?.toDouble(),
      actualUnit: json['actualUnit'] as String?,
      takenAt: (json['takenAt'] as num?)?.toInt(),
      source: $enumDecodeNullable(_$DoseSourceEnumMap, json['source']),
      note: json['note'] as String?,
      effectRating: (json['effectRating'] as num?)?.toInt(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      notificationIds: json['notificationIds'] as String?,
      isRecurringInstance: json['isRecurringInstance'] as bool? ?? false,
      recurrenceRule: json['recurrenceRule'] as String?,
      createdAt: (json['createdAt'] as num).toInt(),
      updatedAt: (json['updatedAt'] as num).toInt(),
    );

Map<String, dynamic> _$DoseScheduleToJson(_DoseSchedule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prescriptionId': instance.prescriptionId,
      'scheduledAt': instance.scheduledAt,
      'status': _$DoseStatusEnumMap[instance.status]!,
      'actualQuantity': instance.actualQuantity,
      'actualUnit': instance.actualUnit,
      'takenAt': instance.takenAt,
      'source': _$DoseSourceEnumMap[instance.source],
      'note': instance.note,
      'effectRating': instance.effectRating,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'notificationIds': instance.notificationIds,
      'isRecurringInstance': instance.isRecurringInstance,
      'recurrenceRule': instance.recurrenceRule,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

const _$DoseStatusEnumMap = {
  DoseStatus.pending: 'pending',
  DoseStatus.taken: 'taken',
  DoseStatus.missed: 'missed',
  DoseStatus.skipped: 'skipped',
  DoseStatus.snoozed: 'snoozed',
  DoseStatus.partial: 'partial',
};

const _$DoseSourceEnumMap = {
  DoseSource.notification: 'notification',
  DoseSource.manual: 'manual',
  DoseSource.imported: 'imported',
};

_DoseLog _$DoseLogFromJson(Map<String, dynamic> json) => _DoseLog(
  id: json['id'] as String,
  doseScheduleId: json['doseScheduleId'] as String,
  prescriptionId: json['prescriptionId'] as String,
  profileId: json['profileId'] as String? ?? 'self',
  status: $enumDecode(_$DoseStatusEnumMap, json['status']),
  scheduledAt: (json['scheduledAt'] as num).toInt(),
  takenAt: (json['takenAt'] as num).toInt(),
  doseQuantity: (json['doseQuantity'] as num).toDouble(),
  doseUnit: json['doseUnit'] as String,
  actualQuantity: (json['actualQuantity'] as num?)?.toDouble(),
  actualUnit: json['actualUnit'] as String?,
  note: json['note'] as String?,
  effectRating: (json['effectRating'] as num?)?.toInt(),
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  source: $enumDecode(_$DoseSourceEnumMap, json['source']),
  createdAt: (json['createdAt'] as num).toInt(),
);

Map<String, dynamic> _$DoseLogToJson(_DoseLog instance) => <String, dynamic>{
  'id': instance.id,
  'doseScheduleId': instance.doseScheduleId,
  'prescriptionId': instance.prescriptionId,
  'profileId': instance.profileId,
  'status': _$DoseStatusEnumMap[instance.status]!,
  'scheduledAt': instance.scheduledAt,
  'takenAt': instance.takenAt,
  'doseQuantity': instance.doseQuantity,
  'doseUnit': instance.doseUnit,
  'actualQuantity': instance.actualQuantity,
  'actualUnit': instance.actualUnit,
  'note': instance.note,
  'effectRating': instance.effectRating,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'source': _$DoseSourceEnumMap[instance.source]!,
  'createdAt': instance.createdAt,
};

_DoseEvent _$DoseEventFromJson(Map<String, dynamic> json) => _DoseEvent(
  id: json['id'] as String,
  prescriptionId: json['prescriptionId'] as String,
  medicationName: json['medicationName'] as String,
  medicationDci: json['medicationDci'] as String?,
  dosage: json['dosage'] as String,
  scheduledAt: (json['scheduledAt'] as num).toInt(),
  status:
      $enumDecodeNullable(_$DoseStatusEnumMap, json['status']) ??
      DoseStatus.pending,
  takenAt: (json['takenAt'] as num?)?.toInt(),
  source: $enumDecodeNullable(_$DoseSourceEnumMap, json['source']),
  note: json['note'] as String?,
  effectRating: (json['effectRating'] as num?)?.toInt(),
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  nextScheduledAt: (json['nextScheduledAt'] as num?)?.toInt(),
);

Map<String, dynamic> _$DoseEventToJson(_DoseEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prescriptionId': instance.prescriptionId,
      'medicationName': instance.medicationName,
      'medicationDci': instance.medicationDci,
      'dosage': instance.dosage,
      'scheduledAt': instance.scheduledAt,
      'status': _$DoseStatusEnumMap[instance.status]!,
      'takenAt': instance.takenAt,
      'source': _$DoseSourceEnumMap[instance.source],
      'note': instance.note,
      'effectRating': instance.effectRating,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'nextScheduledAt': instance.nextScheduledAt,
    };
