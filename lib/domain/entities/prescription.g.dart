// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prescription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DoseWindow _$DoseWindowFromJson(Map<String, dynamic> json) => _DoseWindow(
  beforeMinutes: (json['beforeMinutes'] as num?)?.toInt() ?? 30,
  afterMinutes: (json['afterMinutes'] as num?)?.toInt() ?? 60,
);

Map<String, dynamic> _$DoseWindowToJson(_DoseWindow instance) =>
    <String, dynamic>{
      'beforeMinutes': instance.beforeMinutes,
      'afterMinutes': instance.afterMinutes,
    };

_Prescription _$PrescriptionFromJson(Map<String, dynamic> json) =>
    _Prescription(
      id: json['id'] as String,
      profileId: json['profileId'] as String? ?? 'self',
      medicationId: json['medicationId'] as String,
      medicationName: json['medicationName'] as String,
      medicationDci: json['medicationDci'] as String?,
      medicationDosage: json['medicationDosage'] as String,
      medicationForm: json['medicationForm'] as String,
      medicationRoute: json['medicationRoute'] as String? ?? 'oral',
      doseQuantity: (json['doseQuantity'] as num?)?.toDouble() ?? 1.0,
      doseUnit: json['doseUnit'] as String,
      frequencyConfig: FrequencyConfig.fromJson(
        json['frequencyConfig'] as Map<String, dynamic>,
      ),
      doseWindow: json['doseWindow'] == null
          ? const DoseWindow()
          : DoseWindow.fromJson(json['doseWindow'] as Map<String, dynamic>),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      instructions: json['instructions'] as String?,
      priority:
          $enumDecodeNullable(
            _$PrescriptionPriorityEnumMap,
            json['priority'],
          ) ??
          PrescriptionPriority.normal,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PrescriptionToJson(_Prescription instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profileId': instance.profileId,
      'medicationId': instance.medicationId,
      'medicationName': instance.medicationName,
      'medicationDci': instance.medicationDci,
      'medicationDosage': instance.medicationDosage,
      'medicationForm': instance.medicationForm,
      'medicationRoute': instance.medicationRoute,
      'doseQuantity': instance.doseQuantity,
      'doseUnit': instance.doseUnit,
      'frequencyConfig': instance.frequencyConfig,
      'doseWindow': instance.doseWindow,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'instructions': instance.instructions,
      'priority': _$PrescriptionPriorityEnumMap[instance.priority]!,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$PrescriptionPriorityEnumMap = {
  PrescriptionPriority.normal: 'normal',
  PrescriptionPriority.important: 'important',
  PrescriptionPriority.critical: 'critical',
};
