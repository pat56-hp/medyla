// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Medication _$MedicationFromJson(Map<String, dynamic> json) => _Medication(
  id: json['id'] as String,
  name: json['name'] as String,
  dci: json['dci'] as String,
  dosage: json['dosage'] as String,
  form: $enumDecode(_$MedicationFormEnumMap, json['form']),
  route:
      $enumDecodeNullable(_$AdministrationRouteEnumMap, json['route']) ??
      AdministrationRoute.oral,
  cipCode: json['cipCode'] as String?,
  atcCode: json['atcCode'] as String?,
  manufacturer: json['manufacturer'] as String?,
  isPrescriptionOnly: json['isPrescriptionOnly'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$MedicationToJson(_Medication instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'dci': instance.dci,
      'dosage': instance.dosage,
      'form': _$MedicationFormEnumMap[instance.form]!,
      'route': _$AdministrationRouteEnumMap[instance.route]!,
      'cipCode': instance.cipCode,
      'atcCode': instance.atcCode,
      'manufacturer': instance.manufacturer,
      'isPrescriptionOnly': instance.isPrescriptionOnly,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$MedicationFormEnumMap = {
  MedicationForm.tablet: 'tablet',
  MedicationForm.capsule: 'capsule',
  MedicationForm.liquid: 'liquid',
  MedicationForm.syrup: 'syrup',
  MedicationForm.injection: 'injection',
  MedicationForm.patch: 'patch',
  MedicationForm.inhaler: 'inhaler',
  MedicationForm.suppository: 'suppository',
  MedicationForm.other: 'other',
};

const _$AdministrationRouteEnumMap = {
  AdministrationRoute.oral: 'oral',
  AdministrationRoute.sublingual: 'sublingual',
  AdministrationRoute.topical: 'topical',
  AdministrationRoute.inhalation: 'inhalation',
  AdministrationRoute.rectal: 'rectal',
  AdministrationRoute.vaginal: 'vaginal',
  AdministrationRoute.intramuscular: 'intramuscular',
  AdministrationRoute.intravenous: 'intravenous',
  AdministrationRoute.subcutaneous: 'subcutaneous',
  AdministrationRoute.other: 'other',
};
