// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, Medication> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dciMeta = const VerificationMeta('dci');
  @override
  late final GeneratedColumn<String> dci = GeneratedColumn<String>(
    'dci',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('oral'),
  );
  static const VerificationMeta _cipCodeMeta = const VerificationMeta(
    'cipCode',
  );
  @override
  late final GeneratedColumn<String> cipCode = GeneratedColumn<String>(
    'cip_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atcCodeMeta = const VerificationMeta(
    'atcCode',
  );
  @override
  late final GeneratedColumn<String> atcCode = GeneratedColumn<String>(
    'atc_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPrescriptionOnlyMeta =
      const VerificationMeta('isPrescriptionOnly');
  @override
  late final GeneratedColumn<bool> isPrescriptionOnly = GeneratedColumn<bool>(
    'is_prescription_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_prescription_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    dci,
    dosage,
    form,
    route,
    cipCode,
    atcCode,
    manufacturer,
    isPrescriptionOnly,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medication> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('dci')) {
      context.handle(
        _dciMeta,
        dci.isAcceptableOrUnknown(data['dci']!, _dciMeta),
      );
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('cip_code')) {
      context.handle(
        _cipCodeMeta,
        cipCode.isAcceptableOrUnknown(data['cip_code']!, _cipCodeMeta),
      );
    }
    if (data.containsKey('atc_code')) {
      context.handle(
        _atcCodeMeta,
        atcCode.isAcceptableOrUnknown(data['atc_code']!, _atcCodeMeta),
      );
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    }
    if (data.containsKey('is_prescription_only')) {
      context.handle(
        _isPrescriptionOnlyMeta,
        isPrescriptionOnly.isAcceptableOrUnknown(
          data['is_prescription_only']!,
          _isPrescriptionOnlyMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medication map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medication(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dci'],
      ),
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      )!,
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      )!,
      cipCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cip_code'],
      ),
      atcCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atc_code'],
      ),
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      ),
      isPrescriptionOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_prescription_only'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class Medication extends DataClass implements Insertable<Medication> {
  final String id;
  final String name;
  final String? dci;
  final String dosage;
  final String form;
  final String route;
  final String? cipCode;
  final String? atcCode;
  final String? manufacturer;
  final bool isPrescriptionOnly;
  final int createdAt;
  final int updatedAt;
  const Medication({
    required this.id,
    required this.name,
    this.dci,
    required this.dosage,
    required this.form,
    required this.route,
    this.cipCode,
    this.atcCode,
    this.manufacturer,
    required this.isPrescriptionOnly,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || dci != null) {
      map['dci'] = Variable<String>(dci);
    }
    map['dosage'] = Variable<String>(dosage);
    map['form'] = Variable<String>(form);
    map['route'] = Variable<String>(route);
    if (!nullToAbsent || cipCode != null) {
      map['cip_code'] = Variable<String>(cipCode);
    }
    if (!nullToAbsent || atcCode != null) {
      map['atc_code'] = Variable<String>(atcCode);
    }
    if (!nullToAbsent || manufacturer != null) {
      map['manufacturer'] = Variable<String>(manufacturer);
    }
    map['is_prescription_only'] = Variable<bool>(isPrescriptionOnly);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      name: Value(name),
      dci: dci == null && nullToAbsent ? const Value.absent() : Value(dci),
      dosage: Value(dosage),
      form: Value(form),
      route: Value(route),
      cipCode: cipCode == null && nullToAbsent
          ? const Value.absent()
          : Value(cipCode),
      atcCode: atcCode == null && nullToAbsent
          ? const Value.absent()
          : Value(atcCode),
      manufacturer: manufacturer == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturer),
      isPrescriptionOnly: Value(isPrescriptionOnly),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Medication.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medication(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      dci: serializer.fromJson<String?>(json['dci']),
      dosage: serializer.fromJson<String>(json['dosage']),
      form: serializer.fromJson<String>(json['form']),
      route: serializer.fromJson<String>(json['route']),
      cipCode: serializer.fromJson<String?>(json['cipCode']),
      atcCode: serializer.fromJson<String?>(json['atcCode']),
      manufacturer: serializer.fromJson<String?>(json['manufacturer']),
      isPrescriptionOnly: serializer.fromJson<bool>(json['isPrescriptionOnly']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'dci': serializer.toJson<String?>(dci),
      'dosage': serializer.toJson<String>(dosage),
      'form': serializer.toJson<String>(form),
      'route': serializer.toJson<String>(route),
      'cipCode': serializer.toJson<String?>(cipCode),
      'atcCode': serializer.toJson<String?>(atcCode),
      'manufacturer': serializer.toJson<String?>(manufacturer),
      'isPrescriptionOnly': serializer.toJson<bool>(isPrescriptionOnly),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Medication copyWith({
    String? id,
    String? name,
    Value<String?> dci = const Value.absent(),
    String? dosage,
    String? form,
    String? route,
    Value<String?> cipCode = const Value.absent(),
    Value<String?> atcCode = const Value.absent(),
    Value<String?> manufacturer = const Value.absent(),
    bool? isPrescriptionOnly,
    int? createdAt,
    int? updatedAt,
  }) => Medication(
    id: id ?? this.id,
    name: name ?? this.name,
    dci: dci.present ? dci.value : this.dci,
    dosage: dosage ?? this.dosage,
    form: form ?? this.form,
    route: route ?? this.route,
    cipCode: cipCode.present ? cipCode.value : this.cipCode,
    atcCode: atcCode.present ? atcCode.value : this.atcCode,
    manufacturer: manufacturer.present ? manufacturer.value : this.manufacturer,
    isPrescriptionOnly: isPrescriptionOnly ?? this.isPrescriptionOnly,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Medication copyWithCompanion(MedicationsCompanion data) {
    return Medication(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      dci: data.dci.present ? data.dci.value : this.dci,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      form: data.form.present ? data.form.value : this.form,
      route: data.route.present ? data.route.value : this.route,
      cipCode: data.cipCode.present ? data.cipCode.value : this.cipCode,
      atcCode: data.atcCode.present ? data.atcCode.value : this.atcCode,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      isPrescriptionOnly: data.isPrescriptionOnly.present
          ? data.isPrescriptionOnly.value
          : this.isPrescriptionOnly,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medication(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dci: $dci, ')
          ..write('dosage: $dosage, ')
          ..write('form: $form, ')
          ..write('route: $route, ')
          ..write('cipCode: $cipCode, ')
          ..write('atcCode: $atcCode, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('isPrescriptionOnly: $isPrescriptionOnly, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    dci,
    dosage,
    form,
    route,
    cipCode,
    atcCode,
    manufacturer,
    isPrescriptionOnly,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medication &&
          other.id == this.id &&
          other.name == this.name &&
          other.dci == this.dci &&
          other.dosage == this.dosage &&
          other.form == this.form &&
          other.route == this.route &&
          other.cipCode == this.cipCode &&
          other.atcCode == this.atcCode &&
          other.manufacturer == this.manufacturer &&
          other.isPrescriptionOnly == this.isPrescriptionOnly &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationsCompanion extends UpdateCompanion<Medication> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> dci;
  final Value<String> dosage;
  final Value<String> form;
  final Value<String> route;
  final Value<String?> cipCode;
  final Value<String?> atcCode;
  final Value<String?> manufacturer;
  final Value<bool> isPrescriptionOnly;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.dci = const Value.absent(),
    this.dosage = const Value.absent(),
    this.form = const Value.absent(),
    this.route = const Value.absent(),
    this.cipCode = const Value.absent(),
    this.atcCode = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.isPrescriptionOnly = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsCompanion.insert({
    required String id,
    required String name,
    this.dci = const Value.absent(),
    required String dosage,
    required String form,
    this.route = const Value.absent(),
    this.cipCode = const Value.absent(),
    this.atcCode = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.isPrescriptionOnly = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       dosage = Value(dosage),
       form = Value(form),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Medication> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? dci,
    Expression<String>? dosage,
    Expression<String>? form,
    Expression<String>? route,
    Expression<String>? cipCode,
    Expression<String>? atcCode,
    Expression<String>? manufacturer,
    Expression<bool>? isPrescriptionOnly,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (dci != null) 'dci': dci,
      if (dosage != null) 'dosage': dosage,
      if (form != null) 'form': form,
      if (route != null) 'route': route,
      if (cipCode != null) 'cip_code': cipCode,
      if (atcCode != null) 'atc_code': atcCode,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (isPrescriptionOnly != null)
        'is_prescription_only': isPrescriptionOnly,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? dci,
    Value<String>? dosage,
    Value<String>? form,
    Value<String>? route,
    Value<String?>? cipCode,
    Value<String?>? atcCode,
    Value<String?>? manufacturer,
    Value<bool>? isPrescriptionOnly,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return MedicationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      dci: dci ?? this.dci,
      dosage: dosage ?? this.dosage,
      form: form ?? this.form,
      route: route ?? this.route,
      cipCode: cipCode ?? this.cipCode,
      atcCode: atcCode ?? this.atcCode,
      manufacturer: manufacturer ?? this.manufacturer,
      isPrescriptionOnly: isPrescriptionOnly ?? this.isPrescriptionOnly,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dci.present) {
      map['dci'] = Variable<String>(dci.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (cipCode.present) {
      map['cip_code'] = Variable<String>(cipCode.value);
    }
    if (atcCode.present) {
      map['atc_code'] = Variable<String>(atcCode.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (isPrescriptionOnly.present) {
      map['is_prescription_only'] = Variable<bool>(isPrescriptionOnly.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dci: $dci, ')
          ..write('dosage: $dosage, ')
          ..write('form: $form, ')
          ..write('route: $route, ')
          ..write('cipCode: $cipCode, ')
          ..write('atcCode: $atcCode, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('isPrescriptionOnly: $isPrescriptionOnly, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionsTable extends Prescriptions
    with TableInfo<$PrescriptionsTable, Prescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationNameMeta = const VerificationMeta(
    'medicationName',
  );
  @override
  late final GeneratedColumn<String> medicationName = GeneratedColumn<String>(
    'medication_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationDciMeta = const VerificationMeta(
    'medicationDci',
  );
  @override
  late final GeneratedColumn<String> medicationDci = GeneratedColumn<String>(
    'medication_dci',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _medicationDosageMeta = const VerificationMeta(
    'medicationDosage',
  );
  @override
  late final GeneratedColumn<String> medicationDosage = GeneratedColumn<String>(
    'medication_dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationFormMeta = const VerificationMeta(
    'medicationForm',
  );
  @override
  late final GeneratedColumn<String> medicationForm = GeneratedColumn<String>(
    'medication_form',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationRouteMeta = const VerificationMeta(
    'medicationRoute',
  );
  @override
  late final GeneratedColumn<String> medicationRoute = GeneratedColumn<String>(
    'medication_route',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('oral'),
  );
  static const VerificationMeta _doseQuantityMeta = const VerificationMeta(
    'doseQuantity',
  );
  @override
  late final GeneratedColumn<double> doseQuantity = GeneratedColumn<double>(
    'dose_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseUnitMeta = const VerificationMeta(
    'doseUnit',
  );
  @override
  late final GeneratedColumn<String> doseUnit = GeneratedColumn<String>(
    'dose_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyTypeMeta = const VerificationMeta(
    'frequencyType',
  );
  @override
  late final GeneratedColumn<String> frequencyType = GeneratedColumn<String>(
    'frequency_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyConfigMeta = const VerificationMeta(
    'frequencyConfig',
  );
  @override
  late final GeneratedColumn<String> frequencyConfig = GeneratedColumn<String>(
    'frequency_config',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowBeforeMinutesMeta =
      const VerificationMeta('windowBeforeMinutes');
  @override
  late final GeneratedColumn<int> windowBeforeMinutes = GeneratedColumn<int>(
    'window_before_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _windowAfterMinutesMeta =
      const VerificationMeta('windowAfterMinutes');
  @override
  late final GeneratedColumn<int> windowAfterMinutes = GeneratedColumn<int>(
    'window_after_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<int> startDate = GeneratedColumn<int>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<int> endDate = GeneratedColumn<int>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    medicationId,
    medicationName,
    medicationDci,
    medicationDosage,
    medicationForm,
    medicationRoute,
    doseQuantity,
    doseUnit,
    frequencyType,
    frequencyConfig,
    windowBeforeMinutes,
    windowAfterMinutes,
    startDate,
    endDate,
    instructions,
    priority,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prescription> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('medication_name')) {
      context.handle(
        _medicationNameMeta,
        medicationName.isAcceptableOrUnknown(
          data['medication_name']!,
          _medicationNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationNameMeta);
    }
    if (data.containsKey('medication_dci')) {
      context.handle(
        _medicationDciMeta,
        medicationDci.isAcceptableOrUnknown(
          data['medication_dci']!,
          _medicationDciMeta,
        ),
      );
    }
    if (data.containsKey('medication_dosage')) {
      context.handle(
        _medicationDosageMeta,
        medicationDosage.isAcceptableOrUnknown(
          data['medication_dosage']!,
          _medicationDosageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationDosageMeta);
    }
    if (data.containsKey('medication_form')) {
      context.handle(
        _medicationFormMeta,
        medicationForm.isAcceptableOrUnknown(
          data['medication_form']!,
          _medicationFormMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationFormMeta);
    }
    if (data.containsKey('medication_route')) {
      context.handle(
        _medicationRouteMeta,
        medicationRoute.isAcceptableOrUnknown(
          data['medication_route']!,
          _medicationRouteMeta,
        ),
      );
    }
    if (data.containsKey('dose_quantity')) {
      context.handle(
        _doseQuantityMeta,
        doseQuantity.isAcceptableOrUnknown(
          data['dose_quantity']!,
          _doseQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_doseQuantityMeta);
    }
    if (data.containsKey('dose_unit')) {
      context.handle(
        _doseUnitMeta,
        doseUnit.isAcceptableOrUnknown(data['dose_unit']!, _doseUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_doseUnitMeta);
    }
    if (data.containsKey('frequency_type')) {
      context.handle(
        _frequencyTypeMeta,
        frequencyType.isAcceptableOrUnknown(
          data['frequency_type']!,
          _frequencyTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frequencyTypeMeta);
    }
    if (data.containsKey('frequency_config')) {
      context.handle(
        _frequencyConfigMeta,
        frequencyConfig.isAcceptableOrUnknown(
          data['frequency_config']!,
          _frequencyConfigMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frequencyConfigMeta);
    }
    if (data.containsKey('window_before_minutes')) {
      context.handle(
        _windowBeforeMinutesMeta,
        windowBeforeMinutes.isAcceptableOrUnknown(
          data['window_before_minutes']!,
          _windowBeforeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('window_after_minutes')) {
      context.handle(
        _windowAfterMinutesMeta,
        windowAfterMinutes.isAcceptableOrUnknown(
          data['window_after_minutes']!,
          _windowAfterMinutesMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prescription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      medicationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_name'],
      )!,
      medicationDci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_dci'],
      ),
      medicationDosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_dosage'],
      )!,
      medicationForm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_form'],
      )!,
      medicationRoute: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_route'],
      )!,
      doseQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_quantity'],
      )!,
      doseUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose_unit'],
      )!,
      frequencyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency_type'],
      )!,
      frequencyConfig: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency_config'],
      )!,
      windowBeforeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_before_minutes'],
      )!,
      windowAfterMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_after_minutes'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_date'],
      ),
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PrescriptionsTable createAlias(String alias) {
    return $PrescriptionsTable(attachedDatabase, alias);
  }
}

class Prescription extends DataClass implements Insertable<Prescription> {
  final String id;
  final String profileId;
  final String medicationId;
  final String medicationName;
  final String? medicationDci;
  final String medicationDosage;
  final String medicationForm;
  final String medicationRoute;
  final double doseQuantity;
  final String doseUnit;
  final String frequencyType;
  final String frequencyConfig;
  final int windowBeforeMinutes;
  final int windowAfterMinutes;
  final int startDate;
  final int? endDate;
  final String? instructions;
  final int priority;
  final bool isActive;
  final int createdAt;
  final int updatedAt;
  const Prescription({
    required this.id,
    required this.profileId,
    required this.medicationId,
    required this.medicationName,
    this.medicationDci,
    required this.medicationDosage,
    required this.medicationForm,
    required this.medicationRoute,
    required this.doseQuantity,
    required this.doseUnit,
    required this.frequencyType,
    required this.frequencyConfig,
    required this.windowBeforeMinutes,
    required this.windowAfterMinutes,
    required this.startDate,
    this.endDate,
    this.instructions,
    required this.priority,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['medication_id'] = Variable<String>(medicationId);
    map['medication_name'] = Variable<String>(medicationName);
    if (!nullToAbsent || medicationDci != null) {
      map['medication_dci'] = Variable<String>(medicationDci);
    }
    map['medication_dosage'] = Variable<String>(medicationDosage);
    map['medication_form'] = Variable<String>(medicationForm);
    map['medication_route'] = Variable<String>(medicationRoute);
    map['dose_quantity'] = Variable<double>(doseQuantity);
    map['dose_unit'] = Variable<String>(doseUnit);
    map['frequency_type'] = Variable<String>(frequencyType);
    map['frequency_config'] = Variable<String>(frequencyConfig);
    map['window_before_minutes'] = Variable<int>(windowBeforeMinutes);
    map['window_after_minutes'] = Variable<int>(windowAfterMinutes);
    map['start_date'] = Variable<int>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<int>(endDate);
    }
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    map['priority'] = Variable<int>(priority);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  PrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      medicationId: Value(medicationId),
      medicationName: Value(medicationName),
      medicationDci: medicationDci == null && nullToAbsent
          ? const Value.absent()
          : Value(medicationDci),
      medicationDosage: Value(medicationDosage),
      medicationForm: Value(medicationForm),
      medicationRoute: Value(medicationRoute),
      doseQuantity: Value(doseQuantity),
      doseUnit: Value(doseUnit),
      frequencyType: Value(frequencyType),
      frequencyConfig: Value(frequencyConfig),
      windowBeforeMinutes: Value(windowBeforeMinutes),
      windowAfterMinutes: Value(windowAfterMinutes),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
      priority: Value(priority),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Prescription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prescription(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      medicationName: serializer.fromJson<String>(json['medicationName']),
      medicationDci: serializer.fromJson<String?>(json['medicationDci']),
      medicationDosage: serializer.fromJson<String>(json['medicationDosage']),
      medicationForm: serializer.fromJson<String>(json['medicationForm']),
      medicationRoute: serializer.fromJson<String>(json['medicationRoute']),
      doseQuantity: serializer.fromJson<double>(json['doseQuantity']),
      doseUnit: serializer.fromJson<String>(json['doseUnit']),
      frequencyType: serializer.fromJson<String>(json['frequencyType']),
      frequencyConfig: serializer.fromJson<String>(json['frequencyConfig']),
      windowBeforeMinutes: serializer.fromJson<int>(
        json['windowBeforeMinutes'],
      ),
      windowAfterMinutes: serializer.fromJson<int>(json['windowAfterMinutes']),
      startDate: serializer.fromJson<int>(json['startDate']),
      endDate: serializer.fromJson<int?>(json['endDate']),
      instructions: serializer.fromJson<String?>(json['instructions']),
      priority: serializer.fromJson<int>(json['priority']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'medicationId': serializer.toJson<String>(medicationId),
      'medicationName': serializer.toJson<String>(medicationName),
      'medicationDci': serializer.toJson<String?>(medicationDci),
      'medicationDosage': serializer.toJson<String>(medicationDosage),
      'medicationForm': serializer.toJson<String>(medicationForm),
      'medicationRoute': serializer.toJson<String>(medicationRoute),
      'doseQuantity': serializer.toJson<double>(doseQuantity),
      'doseUnit': serializer.toJson<String>(doseUnit),
      'frequencyType': serializer.toJson<String>(frequencyType),
      'frequencyConfig': serializer.toJson<String>(frequencyConfig),
      'windowBeforeMinutes': serializer.toJson<int>(windowBeforeMinutes),
      'windowAfterMinutes': serializer.toJson<int>(windowAfterMinutes),
      'startDate': serializer.toJson<int>(startDate),
      'endDate': serializer.toJson<int?>(endDate),
      'instructions': serializer.toJson<String?>(instructions),
      'priority': serializer.toJson<int>(priority),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Prescription copyWith({
    String? id,
    String? profileId,
    String? medicationId,
    String? medicationName,
    Value<String?> medicationDci = const Value.absent(),
    String? medicationDosage,
    String? medicationForm,
    String? medicationRoute,
    double? doseQuantity,
    String? doseUnit,
    String? frequencyType,
    String? frequencyConfig,
    int? windowBeforeMinutes,
    int? windowAfterMinutes,
    int? startDate,
    Value<int?> endDate = const Value.absent(),
    Value<String?> instructions = const Value.absent(),
    int? priority,
    bool? isActive,
    int? createdAt,
    int? updatedAt,
  }) => Prescription(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    medicationId: medicationId ?? this.medicationId,
    medicationName: medicationName ?? this.medicationName,
    medicationDci: medicationDci.present
        ? medicationDci.value
        : this.medicationDci,
    medicationDosage: medicationDosage ?? this.medicationDosage,
    medicationForm: medicationForm ?? this.medicationForm,
    medicationRoute: medicationRoute ?? this.medicationRoute,
    doseQuantity: doseQuantity ?? this.doseQuantity,
    doseUnit: doseUnit ?? this.doseUnit,
    frequencyType: frequencyType ?? this.frequencyType,
    frequencyConfig: frequencyConfig ?? this.frequencyConfig,
    windowBeforeMinutes: windowBeforeMinutes ?? this.windowBeforeMinutes,
    windowAfterMinutes: windowAfterMinutes ?? this.windowAfterMinutes,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    instructions: instructions.present ? instructions.value : this.instructions,
    priority: priority ?? this.priority,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Prescription copyWithCompanion(PrescriptionsCompanion data) {
    return Prescription(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      medicationName: data.medicationName.present
          ? data.medicationName.value
          : this.medicationName,
      medicationDci: data.medicationDci.present
          ? data.medicationDci.value
          : this.medicationDci,
      medicationDosage: data.medicationDosage.present
          ? data.medicationDosage.value
          : this.medicationDosage,
      medicationForm: data.medicationForm.present
          ? data.medicationForm.value
          : this.medicationForm,
      medicationRoute: data.medicationRoute.present
          ? data.medicationRoute.value
          : this.medicationRoute,
      doseQuantity: data.doseQuantity.present
          ? data.doseQuantity.value
          : this.doseQuantity,
      doseUnit: data.doseUnit.present ? data.doseUnit.value : this.doseUnit,
      frequencyType: data.frequencyType.present
          ? data.frequencyType.value
          : this.frequencyType,
      frequencyConfig: data.frequencyConfig.present
          ? data.frequencyConfig.value
          : this.frequencyConfig,
      windowBeforeMinutes: data.windowBeforeMinutes.present
          ? data.windowBeforeMinutes.value
          : this.windowBeforeMinutes,
      windowAfterMinutes: data.windowAfterMinutes.present
          ? data.windowAfterMinutes.value
          : this.windowAfterMinutes,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      priority: data.priority.present ? data.priority.value : this.priority,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prescription(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('medicationId: $medicationId, ')
          ..write('medicationName: $medicationName, ')
          ..write('medicationDci: $medicationDci, ')
          ..write('medicationDosage: $medicationDosage, ')
          ..write('medicationForm: $medicationForm, ')
          ..write('medicationRoute: $medicationRoute, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('frequencyType: $frequencyType, ')
          ..write('frequencyConfig: $frequencyConfig, ')
          ..write('windowBeforeMinutes: $windowBeforeMinutes, ')
          ..write('windowAfterMinutes: $windowAfterMinutes, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('instructions: $instructions, ')
          ..write('priority: $priority, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    profileId,
    medicationId,
    medicationName,
    medicationDci,
    medicationDosage,
    medicationForm,
    medicationRoute,
    doseQuantity,
    doseUnit,
    frequencyType,
    frequencyConfig,
    windowBeforeMinutes,
    windowAfterMinutes,
    startDate,
    endDate,
    instructions,
    priority,
    isActive,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prescription &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.medicationId == this.medicationId &&
          other.medicationName == this.medicationName &&
          other.medicationDci == this.medicationDci &&
          other.medicationDosage == this.medicationDosage &&
          other.medicationForm == this.medicationForm &&
          other.medicationRoute == this.medicationRoute &&
          other.doseQuantity == this.doseQuantity &&
          other.doseUnit == this.doseUnit &&
          other.frequencyType == this.frequencyType &&
          other.frequencyConfig == this.frequencyConfig &&
          other.windowBeforeMinutes == this.windowBeforeMinutes &&
          other.windowAfterMinutes == this.windowAfterMinutes &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.instructions == this.instructions &&
          other.priority == this.priority &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PrescriptionsCompanion extends UpdateCompanion<Prescription> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> medicationId;
  final Value<String> medicationName;
  final Value<String?> medicationDci;
  final Value<String> medicationDosage;
  final Value<String> medicationForm;
  final Value<String> medicationRoute;
  final Value<double> doseQuantity;
  final Value<String> doseUnit;
  final Value<String> frequencyType;
  final Value<String> frequencyConfig;
  final Value<int> windowBeforeMinutes;
  final Value<int> windowAfterMinutes;
  final Value<int> startDate;
  final Value<int?> endDate;
  final Value<String?> instructions;
  final Value<int> priority;
  final Value<bool> isActive;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const PrescriptionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.medicationName = const Value.absent(),
    this.medicationDci = const Value.absent(),
    this.medicationDosage = const Value.absent(),
    this.medicationForm = const Value.absent(),
    this.medicationRoute = const Value.absent(),
    this.doseQuantity = const Value.absent(),
    this.doseUnit = const Value.absent(),
    this.frequencyType = const Value.absent(),
    this.frequencyConfig = const Value.absent(),
    this.windowBeforeMinutes = const Value.absent(),
    this.windowAfterMinutes = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.instructions = const Value.absent(),
    this.priority = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionsCompanion.insert({
    required String id,
    this.profileId = const Value.absent(),
    required String medicationId,
    required String medicationName,
    this.medicationDci = const Value.absent(),
    required String medicationDosage,
    required String medicationForm,
    this.medicationRoute = const Value.absent(),
    required double doseQuantity,
    required String doseUnit,
    required String frequencyType,
    required String frequencyConfig,
    this.windowBeforeMinutes = const Value.absent(),
    this.windowAfterMinutes = const Value.absent(),
    required int startDate,
    this.endDate = const Value.absent(),
    this.instructions = const Value.absent(),
    this.priority = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       medicationId = Value(medicationId),
       medicationName = Value(medicationName),
       medicationDosage = Value(medicationDosage),
       medicationForm = Value(medicationForm),
       doseQuantity = Value(doseQuantity),
       doseUnit = Value(doseUnit),
       frequencyType = Value(frequencyType),
       frequencyConfig = Value(frequencyConfig),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Prescription> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? medicationId,
    Expression<String>? medicationName,
    Expression<String>? medicationDci,
    Expression<String>? medicationDosage,
    Expression<String>? medicationForm,
    Expression<String>? medicationRoute,
    Expression<double>? doseQuantity,
    Expression<String>? doseUnit,
    Expression<String>? frequencyType,
    Expression<String>? frequencyConfig,
    Expression<int>? windowBeforeMinutes,
    Expression<int>? windowAfterMinutes,
    Expression<int>? startDate,
    Expression<int>? endDate,
    Expression<String>? instructions,
    Expression<int>? priority,
    Expression<bool>? isActive,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (medicationId != null) 'medication_id': medicationId,
      if (medicationName != null) 'medication_name': medicationName,
      if (medicationDci != null) 'medication_dci': medicationDci,
      if (medicationDosage != null) 'medication_dosage': medicationDosage,
      if (medicationForm != null) 'medication_form': medicationForm,
      if (medicationRoute != null) 'medication_route': medicationRoute,
      if (doseQuantity != null) 'dose_quantity': doseQuantity,
      if (doseUnit != null) 'dose_unit': doseUnit,
      if (frequencyType != null) 'frequency_type': frequencyType,
      if (frequencyConfig != null) 'frequency_config': frequencyConfig,
      if (windowBeforeMinutes != null)
        'window_before_minutes': windowBeforeMinutes,
      if (windowAfterMinutes != null)
        'window_after_minutes': windowAfterMinutes,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (instructions != null) 'instructions': instructions,
      if (priority != null) 'priority': priority,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? medicationId,
    Value<String>? medicationName,
    Value<String?>? medicationDci,
    Value<String>? medicationDosage,
    Value<String>? medicationForm,
    Value<String>? medicationRoute,
    Value<double>? doseQuantity,
    Value<String>? doseUnit,
    Value<String>? frequencyType,
    Value<String>? frequencyConfig,
    Value<int>? windowBeforeMinutes,
    Value<int>? windowAfterMinutes,
    Value<int>? startDate,
    Value<int?>? endDate,
    Value<String?>? instructions,
    Value<int>? priority,
    Value<bool>? isActive,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return PrescriptionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      medicationId: medicationId ?? this.medicationId,
      medicationName: medicationName ?? this.medicationName,
      medicationDci: medicationDci ?? this.medicationDci,
      medicationDosage: medicationDosage ?? this.medicationDosage,
      medicationForm: medicationForm ?? this.medicationForm,
      medicationRoute: medicationRoute ?? this.medicationRoute,
      doseQuantity: doseQuantity ?? this.doseQuantity,
      doseUnit: doseUnit ?? this.doseUnit,
      frequencyType: frequencyType ?? this.frequencyType,
      frequencyConfig: frequencyConfig ?? this.frequencyConfig,
      windowBeforeMinutes: windowBeforeMinutes ?? this.windowBeforeMinutes,
      windowAfterMinutes: windowAfterMinutes ?? this.windowAfterMinutes,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      instructions: instructions ?? this.instructions,
      priority: priority ?? this.priority,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (medicationName.present) {
      map['medication_name'] = Variable<String>(medicationName.value);
    }
    if (medicationDci.present) {
      map['medication_dci'] = Variable<String>(medicationDci.value);
    }
    if (medicationDosage.present) {
      map['medication_dosage'] = Variable<String>(medicationDosage.value);
    }
    if (medicationForm.present) {
      map['medication_form'] = Variable<String>(medicationForm.value);
    }
    if (medicationRoute.present) {
      map['medication_route'] = Variable<String>(medicationRoute.value);
    }
    if (doseQuantity.present) {
      map['dose_quantity'] = Variable<double>(doseQuantity.value);
    }
    if (doseUnit.present) {
      map['dose_unit'] = Variable<String>(doseUnit.value);
    }
    if (frequencyType.present) {
      map['frequency_type'] = Variable<String>(frequencyType.value);
    }
    if (frequencyConfig.present) {
      map['frequency_config'] = Variable<String>(frequencyConfig.value);
    }
    if (windowBeforeMinutes.present) {
      map['window_before_minutes'] = Variable<int>(windowBeforeMinutes.value);
    }
    if (windowAfterMinutes.present) {
      map['window_after_minutes'] = Variable<int>(windowAfterMinutes.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<int>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<int>(endDate.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('medicationId: $medicationId, ')
          ..write('medicationName: $medicationName, ')
          ..write('medicationDci: $medicationDci, ')
          ..write('medicationDosage: $medicationDosage, ')
          ..write('medicationForm: $medicationForm, ')
          ..write('medicationRoute: $medicationRoute, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('frequencyType: $frequencyType, ')
          ..write('frequencyConfig: $frequencyConfig, ')
          ..write('windowBeforeMinutes: $windowBeforeMinutes, ')
          ..write('windowAfterMinutes: $windowAfterMinutes, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('instructions: $instructions, ')
          ..write('priority: $priority, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseSchedulesTable extends DoseSchedules
    with TableInfo<$DoseSchedulesTable, DoseSchedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prescriptionIdMeta = const VerificationMeta(
    'prescriptionId',
  );
  @override
  late final GeneratedColumn<String> prescriptionId = GeneratedColumn<String>(
    'prescription_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<int> scheduledAt = GeneratedColumn<int>(
    'scheduled_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _actualQuantityMeta = const VerificationMeta(
    'actualQuantity',
  );
  @override
  late final GeneratedColumn<double> actualQuantity = GeneratedColumn<double>(
    'actual_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualUnitMeta = const VerificationMeta(
    'actualUnit',
  );
  @override
  late final GeneratedColumn<String> actualUnit = GeneratedColumn<String>(
    'actual_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<int> takenAt = GeneratedColumn<int>(
    'taken_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effectRatingMeta = const VerificationMeta(
    'effectRating',
  );
  @override
  late final GeneratedColumn<int> effectRating = GeneratedColumn<int>(
    'effect_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationIdsMeta = const VerificationMeta(
    'notificationIds',
  );
  @override
  late final GeneratedColumn<String> notificationIds = GeneratedColumn<String>(
    'notification_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isRecurringInstanceMeta =
      const VerificationMeta('isRecurringInstance');
  @override
  late final GeneratedColumn<bool> isRecurringInstance = GeneratedColumn<bool>(
    'is_recurring_instance',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recurring_instance" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _recurrenceRuleMeta = const VerificationMeta(
    'recurrenceRule',
  );
  @override
  late final GeneratedColumn<String> recurrenceRule = GeneratedColumn<String>(
    'recurrence_rule',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prescriptionId,
    scheduledAt,
    status,
    actualQuantity,
    actualUnit,
    takenAt,
    source,
    note,
    effectRating,
    latitude,
    longitude,
    notificationIds,
    isRecurringInstance,
    recurrenceRule,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoseSchedule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
        _prescriptionIdMeta,
        prescriptionId.isAcceptableOrUnknown(
          data['prescription_id']!,
          _prescriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('actual_quantity')) {
      context.handle(
        _actualQuantityMeta,
        actualQuantity.isAcceptableOrUnknown(
          data['actual_quantity']!,
          _actualQuantityMeta,
        ),
      );
    }
    if (data.containsKey('actual_unit')) {
      context.handle(
        _actualUnitMeta,
        actualUnit.isAcceptableOrUnknown(data['actual_unit']!, _actualUnitMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('effect_rating')) {
      context.handle(
        _effectRatingMeta,
        effectRating.isAcceptableOrUnknown(
          data['effect_rating']!,
          _effectRatingMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('notification_ids')) {
      context.handle(
        _notificationIdsMeta,
        notificationIds.isAcceptableOrUnknown(
          data['notification_ids']!,
          _notificationIdsMeta,
        ),
      );
    }
    if (data.containsKey('is_recurring_instance')) {
      context.handle(
        _isRecurringInstanceMeta,
        isRecurringInstance.isAcceptableOrUnknown(
          data['is_recurring_instance']!,
          _isRecurringInstanceMeta,
        ),
      );
    }
    if (data.containsKey('recurrence_rule')) {
      context.handle(
        _recurrenceRuleMeta,
        recurrenceRule.isAcceptableOrUnknown(
          data['recurrence_rule']!,
          _recurrenceRuleMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseSchedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseSchedule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      prescriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_id'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      actualQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_quantity'],
      ),
      actualUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_unit'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taken_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      effectRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effect_rating'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      notificationIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notification_ids'],
      ),
      isRecurringInstance: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recurring_instance'],
      )!,
      recurrenceRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_rule'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DoseSchedulesTable createAlias(String alias) {
    return $DoseSchedulesTable(attachedDatabase, alias);
  }
}

class DoseSchedule extends DataClass implements Insertable<DoseSchedule> {
  final String id;
  final String prescriptionId;
  final int scheduledAt;
  final String status;
  final double? actualQuantity;
  final String? actualUnit;
  final int? takenAt;
  final String? source;
  final String? note;
  final int? effectRating;
  final double? latitude;
  final double? longitude;
  final String? notificationIds;
  final bool isRecurringInstance;
  final String? recurrenceRule;
  final int createdAt;
  final int updatedAt;
  const DoseSchedule({
    required this.id,
    required this.prescriptionId,
    required this.scheduledAt,
    required this.status,
    this.actualQuantity,
    this.actualUnit,
    this.takenAt,
    this.source,
    this.note,
    this.effectRating,
    this.latitude,
    this.longitude,
    this.notificationIds,
    required this.isRecurringInstance,
    this.recurrenceRule,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['prescription_id'] = Variable<String>(prescriptionId);
    map['scheduled_at'] = Variable<int>(scheduledAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || actualQuantity != null) {
      map['actual_quantity'] = Variable<double>(actualQuantity);
    }
    if (!nullToAbsent || actualUnit != null) {
      map['actual_unit'] = Variable<String>(actualUnit);
    }
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<int>(takenAt);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || effectRating != null) {
      map['effect_rating'] = Variable<int>(effectRating);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || notificationIds != null) {
      map['notification_ids'] = Variable<String>(notificationIds);
    }
    map['is_recurring_instance'] = Variable<bool>(isRecurringInstance);
    if (!nullToAbsent || recurrenceRule != null) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DoseSchedulesCompanion toCompanion(bool nullToAbsent) {
    return DoseSchedulesCompanion(
      id: Value(id),
      prescriptionId: Value(prescriptionId),
      scheduledAt: Value(scheduledAt),
      status: Value(status),
      actualQuantity: actualQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(actualQuantity),
      actualUnit: actualUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(actualUnit),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      effectRating: effectRating == null && nullToAbsent
          ? const Value.absent()
          : Value(effectRating),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      notificationIds: notificationIds == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationIds),
      isRecurringInstance: Value(isRecurringInstance),
      recurrenceRule: recurrenceRule == null && nullToAbsent
          ? const Value.absent()
          : Value(recurrenceRule),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DoseSchedule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseSchedule(
      id: serializer.fromJson<String>(json['id']),
      prescriptionId: serializer.fromJson<String>(json['prescriptionId']),
      scheduledAt: serializer.fromJson<int>(json['scheduledAt']),
      status: serializer.fromJson<String>(json['status']),
      actualQuantity: serializer.fromJson<double?>(json['actualQuantity']),
      actualUnit: serializer.fromJson<String?>(json['actualUnit']),
      takenAt: serializer.fromJson<int?>(json['takenAt']),
      source: serializer.fromJson<String?>(json['source']),
      note: serializer.fromJson<String?>(json['note']),
      effectRating: serializer.fromJson<int?>(json['effectRating']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      notificationIds: serializer.fromJson<String?>(json['notificationIds']),
      isRecurringInstance: serializer.fromJson<bool>(
        json['isRecurringInstance'],
      ),
      recurrenceRule: serializer.fromJson<String?>(json['recurrenceRule']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'prescriptionId': serializer.toJson<String>(prescriptionId),
      'scheduledAt': serializer.toJson<int>(scheduledAt),
      'status': serializer.toJson<String>(status),
      'actualQuantity': serializer.toJson<double?>(actualQuantity),
      'actualUnit': serializer.toJson<String?>(actualUnit),
      'takenAt': serializer.toJson<int?>(takenAt),
      'source': serializer.toJson<String?>(source),
      'note': serializer.toJson<String?>(note),
      'effectRating': serializer.toJson<int?>(effectRating),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'notificationIds': serializer.toJson<String?>(notificationIds),
      'isRecurringInstance': serializer.toJson<bool>(isRecurringInstance),
      'recurrenceRule': serializer.toJson<String?>(recurrenceRule),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  DoseSchedule copyWith({
    String? id,
    String? prescriptionId,
    int? scheduledAt,
    String? status,
    Value<double?> actualQuantity = const Value.absent(),
    Value<String?> actualUnit = const Value.absent(),
    Value<int?> takenAt = const Value.absent(),
    Value<String?> source = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<int?> effectRating = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> notificationIds = const Value.absent(),
    bool? isRecurringInstance,
    Value<String?> recurrenceRule = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => DoseSchedule(
    id: id ?? this.id,
    prescriptionId: prescriptionId ?? this.prescriptionId,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    status: status ?? this.status,
    actualQuantity: actualQuantity.present
        ? actualQuantity.value
        : this.actualQuantity,
    actualUnit: actualUnit.present ? actualUnit.value : this.actualUnit,
    takenAt: takenAt.present ? takenAt.value : this.takenAt,
    source: source.present ? source.value : this.source,
    note: note.present ? note.value : this.note,
    effectRating: effectRating.present ? effectRating.value : this.effectRating,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    notificationIds: notificationIds.present
        ? notificationIds.value
        : this.notificationIds,
    isRecurringInstance: isRecurringInstance ?? this.isRecurringInstance,
    recurrenceRule: recurrenceRule.present
        ? recurrenceRule.value
        : this.recurrenceRule,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DoseSchedule copyWithCompanion(DoseSchedulesCompanion data) {
    return DoseSchedule(
      id: data.id.present ? data.id.value : this.id,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      status: data.status.present ? data.status.value : this.status,
      actualQuantity: data.actualQuantity.present
          ? data.actualQuantity.value
          : this.actualQuantity,
      actualUnit: data.actualUnit.present
          ? data.actualUnit.value
          : this.actualUnit,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      source: data.source.present ? data.source.value : this.source,
      note: data.note.present ? data.note.value : this.note,
      effectRating: data.effectRating.present
          ? data.effectRating.value
          : this.effectRating,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      notificationIds: data.notificationIds.present
          ? data.notificationIds.value
          : this.notificationIds,
      isRecurringInstance: data.isRecurringInstance.present
          ? data.isRecurringInstance.value
          : this.isRecurringInstance,
      recurrenceRule: data.recurrenceRule.present
          ? data.recurrenceRule.value
          : this.recurrenceRule,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseSchedule(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('actualUnit: $actualUnit, ')
          ..write('takenAt: $takenAt, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('effectRating: $effectRating, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('notificationIds: $notificationIds, ')
          ..write('isRecurringInstance: $isRecurringInstance, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    prescriptionId,
    scheduledAt,
    status,
    actualQuantity,
    actualUnit,
    takenAt,
    source,
    note,
    effectRating,
    latitude,
    longitude,
    notificationIds,
    isRecurringInstance,
    recurrenceRule,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseSchedule &&
          other.id == this.id &&
          other.prescriptionId == this.prescriptionId &&
          other.scheduledAt == this.scheduledAt &&
          other.status == this.status &&
          other.actualQuantity == this.actualQuantity &&
          other.actualUnit == this.actualUnit &&
          other.takenAt == this.takenAt &&
          other.source == this.source &&
          other.note == this.note &&
          other.effectRating == this.effectRating &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.notificationIds == this.notificationIds &&
          other.isRecurringInstance == this.isRecurringInstance &&
          other.recurrenceRule == this.recurrenceRule &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DoseSchedulesCompanion extends UpdateCompanion<DoseSchedule> {
  final Value<String> id;
  final Value<String> prescriptionId;
  final Value<int> scheduledAt;
  final Value<String> status;
  final Value<double?> actualQuantity;
  final Value<String?> actualUnit;
  final Value<int?> takenAt;
  final Value<String?> source;
  final Value<String?> note;
  final Value<int?> effectRating;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> notificationIds;
  final Value<bool> isRecurringInstance;
  final Value<String?> recurrenceRule;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const DoseSchedulesCompanion({
    this.id = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.status = const Value.absent(),
    this.actualQuantity = const Value.absent(),
    this.actualUnit = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.effectRating = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.notificationIds = const Value.absent(),
    this.isRecurringInstance = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseSchedulesCompanion.insert({
    required String id,
    required String prescriptionId,
    required int scheduledAt,
    this.status = const Value.absent(),
    this.actualQuantity = const Value.absent(),
    this.actualUnit = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.effectRating = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.notificationIds = const Value.absent(),
    this.isRecurringInstance = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       prescriptionId = Value(prescriptionId),
       scheduledAt = Value(scheduledAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DoseSchedule> custom({
    Expression<String>? id,
    Expression<String>? prescriptionId,
    Expression<int>? scheduledAt,
    Expression<String>? status,
    Expression<double>? actualQuantity,
    Expression<String>? actualUnit,
    Expression<int>? takenAt,
    Expression<String>? source,
    Expression<String>? note,
    Expression<int>? effectRating,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? notificationIds,
    Expression<bool>? isRecurringInstance,
    Expression<String>? recurrenceRule,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (status != null) 'status': status,
      if (actualQuantity != null) 'actual_quantity': actualQuantity,
      if (actualUnit != null) 'actual_unit': actualUnit,
      if (takenAt != null) 'taken_at': takenAt,
      if (source != null) 'source': source,
      if (note != null) 'note': note,
      if (effectRating != null) 'effect_rating': effectRating,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (notificationIds != null) 'notification_ids': notificationIds,
      if (isRecurringInstance != null)
        'is_recurring_instance': isRecurringInstance,
      if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? prescriptionId,
    Value<int>? scheduledAt,
    Value<String>? status,
    Value<double?>? actualQuantity,
    Value<String?>? actualUnit,
    Value<int?>? takenAt,
    Value<String?>? source,
    Value<String?>? note,
    Value<int?>? effectRating,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? notificationIds,
    Value<bool>? isRecurringInstance,
    Value<String?>? recurrenceRule,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return DoseSchedulesCompanion(
      id: id ?? this.id,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      status: status ?? this.status,
      actualQuantity: actualQuantity ?? this.actualQuantity,
      actualUnit: actualUnit ?? this.actualUnit,
      takenAt: takenAt ?? this.takenAt,
      source: source ?? this.source,
      note: note ?? this.note,
      effectRating: effectRating ?? this.effectRating,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      notificationIds: notificationIds ?? this.notificationIds,
      isRecurringInstance: isRecurringInstance ?? this.isRecurringInstance,
      recurrenceRule: recurrenceRule ?? this.recurrenceRule,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<String>(prescriptionId.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<int>(scheduledAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (actualQuantity.present) {
      map['actual_quantity'] = Variable<double>(actualQuantity.value);
    }
    if (actualUnit.present) {
      map['actual_unit'] = Variable<String>(actualUnit.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<int>(takenAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (effectRating.present) {
      map['effect_rating'] = Variable<int>(effectRating.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (notificationIds.present) {
      map['notification_ids'] = Variable<String>(notificationIds.value);
    }
    if (isRecurringInstance.present) {
      map['is_recurring_instance'] = Variable<bool>(isRecurringInstance.value);
    }
    if (recurrenceRule.present) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('actualUnit: $actualUnit, ')
          ..write('takenAt: $takenAt, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('effectRating: $effectRating, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('notificationIds: $notificationIds, ')
          ..write('isRecurringInstance: $isRecurringInstance, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseLogsTable extends DoseLogs with TableInfo<$DoseLogsTable, DoseLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseScheduleIdMeta = const VerificationMeta(
    'doseScheduleId',
  );
  @override
  late final GeneratedColumn<String> doseScheduleId = GeneratedColumn<String>(
    'dose_schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prescriptionIdMeta = const VerificationMeta(
    'prescriptionId',
  );
  @override
  late final GeneratedColumn<String> prescriptionId = GeneratedColumn<String>(
    'prescription_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<int> scheduledAt = GeneratedColumn<int>(
    'scheduled_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<int> takenAt = GeneratedColumn<int>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseQuantityMeta = const VerificationMeta(
    'doseQuantity',
  );
  @override
  late final GeneratedColumn<double> doseQuantity = GeneratedColumn<double>(
    'dose_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseUnitMeta = const VerificationMeta(
    'doseUnit',
  );
  @override
  late final GeneratedColumn<String> doseUnit = GeneratedColumn<String>(
    'dose_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualQuantityMeta = const VerificationMeta(
    'actualQuantity',
  );
  @override
  late final GeneratedColumn<double> actualQuantity = GeneratedColumn<double>(
    'actual_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualUnitMeta = const VerificationMeta(
    'actualUnit',
  );
  @override
  late final GeneratedColumn<String> actualUnit = GeneratedColumn<String>(
    'actual_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effectRatingMeta = const VerificationMeta(
    'effectRating',
  );
  @override
  late final GeneratedColumn<int> effectRating = GeneratedColumn<int>(
    'effect_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    doseScheduleId,
    prescriptionId,
    profileId,
    status,
    scheduledAt,
    takenAt,
    doseQuantity,
    doseUnit,
    actualQuantity,
    actualUnit,
    note,
    effectRating,
    latitude,
    longitude,
    source,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoseLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('dose_schedule_id')) {
      context.handle(
        _doseScheduleIdMeta,
        doseScheduleId.isAcceptableOrUnknown(
          data['dose_schedule_id']!,
          _doseScheduleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_doseScheduleIdMeta);
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
        _prescriptionIdMeta,
        prescriptionId.isAcceptableOrUnknown(
          data['prescription_id']!,
          _prescriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('dose_quantity')) {
      context.handle(
        _doseQuantityMeta,
        doseQuantity.isAcceptableOrUnknown(
          data['dose_quantity']!,
          _doseQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_doseQuantityMeta);
    }
    if (data.containsKey('dose_unit')) {
      context.handle(
        _doseUnitMeta,
        doseUnit.isAcceptableOrUnknown(data['dose_unit']!, _doseUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_doseUnitMeta);
    }
    if (data.containsKey('actual_quantity')) {
      context.handle(
        _actualQuantityMeta,
        actualQuantity.isAcceptableOrUnknown(
          data['actual_quantity']!,
          _actualQuantityMeta,
        ),
      );
    }
    if (data.containsKey('actual_unit')) {
      context.handle(
        _actualUnitMeta,
        actualUnit.isAcceptableOrUnknown(data['actual_unit']!, _actualUnitMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('effect_rating')) {
      context.handle(
        _effectRatingMeta,
        effectRating.isAcceptableOrUnknown(
          data['effect_rating']!,
          _effectRatingMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      doseScheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose_schedule_id'],
      )!,
      prescriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_at'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taken_at'],
      )!,
      doseQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_quantity'],
      )!,
      doseUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose_unit'],
      )!,
      actualQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_quantity'],
      ),
      actualUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_unit'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      effectRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effect_rating'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DoseLogsTable createAlias(String alias) {
    return $DoseLogsTable(attachedDatabase, alias);
  }
}

class DoseLog extends DataClass implements Insertable<DoseLog> {
  final String id;
  final String doseScheduleId;
  final String prescriptionId;
  final String profileId;
  final String status;
  final int scheduledAt;
  final int takenAt;
  final double doseQuantity;
  final String doseUnit;
  final double? actualQuantity;
  final String? actualUnit;
  final String? note;
  final int? effectRating;
  final double? latitude;
  final double? longitude;
  final String source;
  final int createdAt;
  const DoseLog({
    required this.id,
    required this.doseScheduleId,
    required this.prescriptionId,
    required this.profileId,
    required this.status,
    required this.scheduledAt,
    required this.takenAt,
    required this.doseQuantity,
    required this.doseUnit,
    this.actualQuantity,
    this.actualUnit,
    this.note,
    this.effectRating,
    this.latitude,
    this.longitude,
    required this.source,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dose_schedule_id'] = Variable<String>(doseScheduleId);
    map['prescription_id'] = Variable<String>(prescriptionId);
    map['profile_id'] = Variable<String>(profileId);
    map['status'] = Variable<String>(status);
    map['scheduled_at'] = Variable<int>(scheduledAt);
    map['taken_at'] = Variable<int>(takenAt);
    map['dose_quantity'] = Variable<double>(doseQuantity);
    map['dose_unit'] = Variable<String>(doseUnit);
    if (!nullToAbsent || actualQuantity != null) {
      map['actual_quantity'] = Variable<double>(actualQuantity);
    }
    if (!nullToAbsent || actualUnit != null) {
      map['actual_unit'] = Variable<String>(actualUnit);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || effectRating != null) {
      map['effect_rating'] = Variable<int>(effectRating);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  DoseLogsCompanion toCompanion(bool nullToAbsent) {
    return DoseLogsCompanion(
      id: Value(id),
      doseScheduleId: Value(doseScheduleId),
      prescriptionId: Value(prescriptionId),
      profileId: Value(profileId),
      status: Value(status),
      scheduledAt: Value(scheduledAt),
      takenAt: Value(takenAt),
      doseQuantity: Value(doseQuantity),
      doseUnit: Value(doseUnit),
      actualQuantity: actualQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(actualQuantity),
      actualUnit: actualUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(actualUnit),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      effectRating: effectRating == null && nullToAbsent
          ? const Value.absent()
          : Value(effectRating),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory DoseLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseLog(
      id: serializer.fromJson<String>(json['id']),
      doseScheduleId: serializer.fromJson<String>(json['doseScheduleId']),
      prescriptionId: serializer.fromJson<String>(json['prescriptionId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      status: serializer.fromJson<String>(json['status']),
      scheduledAt: serializer.fromJson<int>(json['scheduledAt']),
      takenAt: serializer.fromJson<int>(json['takenAt']),
      doseQuantity: serializer.fromJson<double>(json['doseQuantity']),
      doseUnit: serializer.fromJson<String>(json['doseUnit']),
      actualQuantity: serializer.fromJson<double?>(json['actualQuantity']),
      actualUnit: serializer.fromJson<String?>(json['actualUnit']),
      note: serializer.fromJson<String?>(json['note']),
      effectRating: serializer.fromJson<int?>(json['effectRating']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'doseScheduleId': serializer.toJson<String>(doseScheduleId),
      'prescriptionId': serializer.toJson<String>(prescriptionId),
      'profileId': serializer.toJson<String>(profileId),
      'status': serializer.toJson<String>(status),
      'scheduledAt': serializer.toJson<int>(scheduledAt),
      'takenAt': serializer.toJson<int>(takenAt),
      'doseQuantity': serializer.toJson<double>(doseQuantity),
      'doseUnit': serializer.toJson<String>(doseUnit),
      'actualQuantity': serializer.toJson<double?>(actualQuantity),
      'actualUnit': serializer.toJson<String?>(actualUnit),
      'note': serializer.toJson<String?>(note),
      'effectRating': serializer.toJson<int?>(effectRating),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  DoseLog copyWith({
    String? id,
    String? doseScheduleId,
    String? prescriptionId,
    String? profileId,
    String? status,
    int? scheduledAt,
    int? takenAt,
    double? doseQuantity,
    String? doseUnit,
    Value<double?> actualQuantity = const Value.absent(),
    Value<String?> actualUnit = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<int?> effectRating = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? source,
    int? createdAt,
  }) => DoseLog(
    id: id ?? this.id,
    doseScheduleId: doseScheduleId ?? this.doseScheduleId,
    prescriptionId: prescriptionId ?? this.prescriptionId,
    profileId: profileId ?? this.profileId,
    status: status ?? this.status,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    takenAt: takenAt ?? this.takenAt,
    doseQuantity: doseQuantity ?? this.doseQuantity,
    doseUnit: doseUnit ?? this.doseUnit,
    actualQuantity: actualQuantity.present
        ? actualQuantity.value
        : this.actualQuantity,
    actualUnit: actualUnit.present ? actualUnit.value : this.actualUnit,
    note: note.present ? note.value : this.note,
    effectRating: effectRating.present ? effectRating.value : this.effectRating,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
  );
  DoseLog copyWithCompanion(DoseLogsCompanion data) {
    return DoseLog(
      id: data.id.present ? data.id.value : this.id,
      doseScheduleId: data.doseScheduleId.present
          ? data.doseScheduleId.value
          : this.doseScheduleId,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      status: data.status.present ? data.status.value : this.status,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      doseQuantity: data.doseQuantity.present
          ? data.doseQuantity.value
          : this.doseQuantity,
      doseUnit: data.doseUnit.present ? data.doseUnit.value : this.doseUnit,
      actualQuantity: data.actualQuantity.present
          ? data.actualQuantity.value
          : this.actualQuantity,
      actualUnit: data.actualUnit.present
          ? data.actualUnit.value
          : this.actualUnit,
      note: data.note.present ? data.note.value : this.note,
      effectRating: data.effectRating.present
          ? data.effectRating.value
          : this.effectRating,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseLog(')
          ..write('id: $id, ')
          ..write('doseScheduleId: $doseScheduleId, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('profileId: $profileId, ')
          ..write('status: $status, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('actualUnit: $actualUnit, ')
          ..write('note: $note, ')
          ..write('effectRating: $effectRating, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    doseScheduleId,
    prescriptionId,
    profileId,
    status,
    scheduledAt,
    takenAt,
    doseQuantity,
    doseUnit,
    actualQuantity,
    actualUnit,
    note,
    effectRating,
    latitude,
    longitude,
    source,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseLog &&
          other.id == this.id &&
          other.doseScheduleId == this.doseScheduleId &&
          other.prescriptionId == this.prescriptionId &&
          other.profileId == this.profileId &&
          other.status == this.status &&
          other.scheduledAt == this.scheduledAt &&
          other.takenAt == this.takenAt &&
          other.doseQuantity == this.doseQuantity &&
          other.doseUnit == this.doseUnit &&
          other.actualQuantity == this.actualQuantity &&
          other.actualUnit == this.actualUnit &&
          other.note == this.note &&
          other.effectRating == this.effectRating &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.source == this.source &&
          other.createdAt == this.createdAt);
}

class DoseLogsCompanion extends UpdateCompanion<DoseLog> {
  final Value<String> id;
  final Value<String> doseScheduleId;
  final Value<String> prescriptionId;
  final Value<String> profileId;
  final Value<String> status;
  final Value<int> scheduledAt;
  final Value<int> takenAt;
  final Value<double> doseQuantity;
  final Value<String> doseUnit;
  final Value<double?> actualQuantity;
  final Value<String?> actualUnit;
  final Value<String?> note;
  final Value<int?> effectRating;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> source;
  final Value<int> createdAt;
  final Value<int> rowid;
  const DoseLogsCompanion({
    this.id = const Value.absent(),
    this.doseScheduleId = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.status = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.doseQuantity = const Value.absent(),
    this.doseUnit = const Value.absent(),
    this.actualQuantity = const Value.absent(),
    this.actualUnit = const Value.absent(),
    this.note = const Value.absent(),
    this.effectRating = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseLogsCompanion.insert({
    required String id,
    required String doseScheduleId,
    required String prescriptionId,
    this.profileId = const Value.absent(),
    required String status,
    required int scheduledAt,
    required int takenAt,
    required double doseQuantity,
    required String doseUnit,
    this.actualQuantity = const Value.absent(),
    this.actualUnit = const Value.absent(),
    this.note = const Value.absent(),
    this.effectRating = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    required String source,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       doseScheduleId = Value(doseScheduleId),
       prescriptionId = Value(prescriptionId),
       status = Value(status),
       scheduledAt = Value(scheduledAt),
       takenAt = Value(takenAt),
       doseQuantity = Value(doseQuantity),
       doseUnit = Value(doseUnit),
       source = Value(source),
       createdAt = Value(createdAt);
  static Insertable<DoseLog> custom({
    Expression<String>? id,
    Expression<String>? doseScheduleId,
    Expression<String>? prescriptionId,
    Expression<String>? profileId,
    Expression<String>? status,
    Expression<int>? scheduledAt,
    Expression<int>? takenAt,
    Expression<double>? doseQuantity,
    Expression<String>? doseUnit,
    Expression<double>? actualQuantity,
    Expression<String>? actualUnit,
    Expression<String>? note,
    Expression<int>? effectRating,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? source,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (doseScheduleId != null) 'dose_schedule_id': doseScheduleId,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (profileId != null) 'profile_id': profileId,
      if (status != null) 'status': status,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (takenAt != null) 'taken_at': takenAt,
      if (doseQuantity != null) 'dose_quantity': doseQuantity,
      if (doseUnit != null) 'dose_unit': doseUnit,
      if (actualQuantity != null) 'actual_quantity': actualQuantity,
      if (actualUnit != null) 'actual_unit': actualUnit,
      if (note != null) 'note': note,
      if (effectRating != null) 'effect_rating': effectRating,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? doseScheduleId,
    Value<String>? prescriptionId,
    Value<String>? profileId,
    Value<String>? status,
    Value<int>? scheduledAt,
    Value<int>? takenAt,
    Value<double>? doseQuantity,
    Value<String>? doseUnit,
    Value<double?>? actualQuantity,
    Value<String?>? actualUnit,
    Value<String?>? note,
    Value<int?>? effectRating,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? source,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return DoseLogsCompanion(
      id: id ?? this.id,
      doseScheduleId: doseScheduleId ?? this.doseScheduleId,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      profileId: profileId ?? this.profileId,
      status: status ?? this.status,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      takenAt: takenAt ?? this.takenAt,
      doseQuantity: doseQuantity ?? this.doseQuantity,
      doseUnit: doseUnit ?? this.doseUnit,
      actualQuantity: actualQuantity ?? this.actualQuantity,
      actualUnit: actualUnit ?? this.actualUnit,
      note: note ?? this.note,
      effectRating: effectRating ?? this.effectRating,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (doseScheduleId.present) {
      map['dose_schedule_id'] = Variable<String>(doseScheduleId.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<String>(prescriptionId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<int>(scheduledAt.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<int>(takenAt.value);
    }
    if (doseQuantity.present) {
      map['dose_quantity'] = Variable<double>(doseQuantity.value);
    }
    if (doseUnit.present) {
      map['dose_unit'] = Variable<String>(doseUnit.value);
    }
    if (actualQuantity.present) {
      map['actual_quantity'] = Variable<double>(actualQuantity.value);
    }
    if (actualUnit.present) {
      map['actual_unit'] = Variable<String>(actualUnit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (effectRating.present) {
      map['effect_rating'] = Variable<int>(effectRating.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogsCompanion(')
          ..write('id: $id, ')
          ..write('doseScheduleId: $doseScheduleId, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('profileId: $profileId, ')
          ..write('status: $status, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('actualUnit: $actualUnit, ')
          ..write('note: $note, ')
          ..write('effectRating: $effectRating, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<int> birthDate = GeneratedColumn<int>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('fr'),
  );
  static const VerificationMeta _timezoneIanaMeta = const VerificationMeta(
    'timezoneIana',
  );
  @override
  late final GeneratedColumn<String> timezoneIana = GeneratedColumn<String>(
    'timezone_iana',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentGivenAtMeta = const VerificationMeta(
    'consentGivenAt',
  );
  @override
  late final GeneratedColumn<int> consentGivenAt = GeneratedColumn<int>(
    'consent_given_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentVersionHashMeta =
      const VerificationMeta('consentVersionHash');
  @override
  late final GeneratedColumn<String> consentVersionHash =
      GeneratedColumn<String>(
        'consent_version_hash',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    birthDate,
    weightKg,
    heightCm,
    gender,
    themeMode,
    languageCode,
    timezoneIana,
    consentGivenAt,
    consentVersionHash,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('timezone_iana')) {
      context.handle(
        _timezoneIanaMeta,
        timezoneIana.isAcceptableOrUnknown(
          data['timezone_iana']!,
          _timezoneIanaMeta,
        ),
      );
    }
    if (data.containsKey('consent_given_at')) {
      context.handle(
        _consentGivenAtMeta,
        consentGivenAt.isAcceptableOrUnknown(
          data['consent_given_at']!,
          _consentGivenAtMeta,
        ),
      );
    }
    if (data.containsKey('consent_version_hash')) {
      context.handle(
        _consentVersionHashMeta,
        consentVersionHash.isAcceptableOrUnknown(
          data['consent_version_hash']!,
          _consentVersionHashMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_date'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      timezoneIana: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone_iana'],
      ),
      consentGivenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consent_given_at'],
      ),
      consentVersionHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_version_hash'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final String name;
  final int? birthDate;
  final double? weightKg;
  final double? heightCm;
  final String? gender;
  final String themeMode;
  final String languageCode;
  final String? timezoneIana;
  final int? consentGivenAt;
  final String? consentVersionHash;
  final bool isActive;
  final int createdAt;
  final int updatedAt;
  const Profile({
    required this.id,
    required this.name,
    this.birthDate,
    this.weightKg,
    this.heightCm,
    this.gender,
    required this.themeMode,
    required this.languageCode,
    this.timezoneIana,
    this.consentGivenAt,
    this.consentVersionHash,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<int>(birthDate);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    map['theme_mode'] = Variable<String>(themeMode);
    map['language_code'] = Variable<String>(languageCode);
    if (!nullToAbsent || timezoneIana != null) {
      map['timezone_iana'] = Variable<String>(timezoneIana);
    }
    if (!nullToAbsent || consentGivenAt != null) {
      map['consent_given_at'] = Variable<int>(consentGivenAt);
    }
    if (!nullToAbsent || consentVersionHash != null) {
      map['consent_version_hash'] = Variable<String>(consentVersionHash);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      name: Value(name),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      themeMode: Value(themeMode),
      languageCode: Value(languageCode),
      timezoneIana: timezoneIana == null && nullToAbsent
          ? const Value.absent()
          : Value(timezoneIana),
      consentGivenAt: consentGivenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(consentGivenAt),
      consentVersionHash: consentVersionHash == null && nullToAbsent
          ? const Value.absent()
          : Value(consentVersionHash),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      birthDate: serializer.fromJson<int?>(json['birthDate']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      gender: serializer.fromJson<String?>(json['gender']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      timezoneIana: serializer.fromJson<String?>(json['timezoneIana']),
      consentGivenAt: serializer.fromJson<int?>(json['consentGivenAt']),
      consentVersionHash: serializer.fromJson<String?>(
        json['consentVersionHash'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'birthDate': serializer.toJson<int?>(birthDate),
      'weightKg': serializer.toJson<double?>(weightKg),
      'heightCm': serializer.toJson<double?>(heightCm),
      'gender': serializer.toJson<String?>(gender),
      'themeMode': serializer.toJson<String>(themeMode),
      'languageCode': serializer.toJson<String>(languageCode),
      'timezoneIana': serializer.toJson<String?>(timezoneIana),
      'consentGivenAt': serializer.toJson<int?>(consentGivenAt),
      'consentVersionHash': serializer.toJson<String?>(consentVersionHash),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Profile copyWith({
    String? id,
    String? name,
    Value<int?> birthDate = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    String? themeMode,
    String? languageCode,
    Value<String?> timezoneIana = const Value.absent(),
    Value<int?> consentGivenAt = const Value.absent(),
    Value<String?> consentVersionHash = const Value.absent(),
    bool? isActive,
    int? createdAt,
    int? updatedAt,
  }) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    gender: gender.present ? gender.value : this.gender,
    themeMode: themeMode ?? this.themeMode,
    languageCode: languageCode ?? this.languageCode,
    timezoneIana: timezoneIana.present ? timezoneIana.value : this.timezoneIana,
    consentGivenAt: consentGivenAt.present
        ? consentGivenAt.value
        : this.consentGivenAt,
    consentVersionHash: consentVersionHash.present
        ? consentVersionHash.value
        : this.consentVersionHash,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      gender: data.gender.present ? data.gender.value : this.gender,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      timezoneIana: data.timezoneIana.present
          ? data.timezoneIana.value
          : this.timezoneIana,
      consentGivenAt: data.consentGivenAt.present
          ? data.consentGivenAt.value
          : this.consentGivenAt,
      consentVersionHash: data.consentVersionHash.present
          ? data.consentVersionHash.value
          : this.consentVersionHash,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('gender: $gender, ')
          ..write('themeMode: $themeMode, ')
          ..write('languageCode: $languageCode, ')
          ..write('timezoneIana: $timezoneIana, ')
          ..write('consentGivenAt: $consentGivenAt, ')
          ..write('consentVersionHash: $consentVersionHash, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    birthDate,
    weightKg,
    heightCm,
    gender,
    themeMode,
    languageCode,
    timezoneIana,
    consentGivenAt,
    consentVersionHash,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.name == this.name &&
          other.birthDate == this.birthDate &&
          other.weightKg == this.weightKg &&
          other.heightCm == this.heightCm &&
          other.gender == this.gender &&
          other.themeMode == this.themeMode &&
          other.languageCode == this.languageCode &&
          other.timezoneIana == this.timezoneIana &&
          other.consentGivenAt == this.consentGivenAt &&
          other.consentVersionHash == this.consentVersionHash &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<String> name;
  final Value<int?> birthDate;
  final Value<double?> weightKg;
  final Value<double?> heightCm;
  final Value<String?> gender;
  final Value<String> themeMode;
  final Value<String> languageCode;
  final Value<String?> timezoneIana;
  final Value<int?> consentGivenAt;
  final Value<String?> consentVersionHash;
  final Value<bool> isActive;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.gender = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.timezoneIana = const Value.absent(),
    this.consentGivenAt = const Value.absent(),
    this.consentVersionHash = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String name,
    this.birthDate = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.gender = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.timezoneIana = const Value.absent(),
    this.consentGivenAt = const Value.absent(),
    this.consentVersionHash = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? birthDate,
    Expression<double>? weightKg,
    Expression<double>? heightCm,
    Expression<String>? gender,
    Expression<String>? themeMode,
    Expression<String>? languageCode,
    Expression<String>? timezoneIana,
    Expression<int>? consentGivenAt,
    Expression<String>? consentVersionHash,
    Expression<bool>? isActive,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (birthDate != null) 'birth_date': birthDate,
      if (weightKg != null) 'weight_kg': weightKg,
      if (heightCm != null) 'height_cm': heightCm,
      if (gender != null) 'gender': gender,
      if (themeMode != null) 'theme_mode': themeMode,
      if (languageCode != null) 'language_code': languageCode,
      if (timezoneIana != null) 'timezone_iana': timezoneIana,
      if (consentGivenAt != null) 'consent_given_at': consentGivenAt,
      if (consentVersionHash != null)
        'consent_version_hash': consentVersionHash,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int?>? birthDate,
    Value<double?>? weightKg,
    Value<double?>? heightCm,
    Value<String?>? gender,
    Value<String>? themeMode,
    Value<String>? languageCode,
    Value<String?>? timezoneIana,
    Value<int?>? consentGivenAt,
    Value<String?>? consentVersionHash,
    Value<bool>? isActive,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      gender: gender ?? this.gender,
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      timezoneIana: timezoneIana ?? this.timezoneIana,
      consentGivenAt: consentGivenAt ?? this.consentGivenAt,
      consentVersionHash: consentVersionHash ?? this.consentVersionHash,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<int>(birthDate.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (timezoneIana.present) {
      map['timezone_iana'] = Variable<String>(timezoneIana.value);
    }
    if (consentGivenAt.present) {
      map['consent_given_at'] = Variable<int>(consentGivenAt.value);
    }
    if (consentVersionHash.present) {
      map['consent_version_hash'] = Variable<String>(consentVersionHash.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('gender: $gender, ')
          ..write('themeMode: $themeMode, ')
          ..write('languageCode: $languageCode, ')
          ..write('timezoneIana: $timezoneIana, ')
          ..write('consentGivenAt: $consentGivenAt, ')
          ..write('consentVersionHash: $consentVersionHash, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [settingKey, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String settingKey;
  final String value;
  final int updatedAt;
  const Setting({
    required this.settingKey,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['setting_key'] = Variable<String>(settingKey);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      settingKey: Value(settingKey),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      settingKey: serializer.fromJson<String>(json['settingKey']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'settingKey': serializer.toJson<String>(settingKey),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Setting copyWith({String? settingKey, String? value, int? updatedAt}) =>
      Setting(
        settingKey: settingKey ?? this.settingKey,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(settingKey, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.settingKey == this.settingKey &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> settingKey;
  final Value<String> value;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const SettingsCompanion({
    this.settingKey = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String settingKey,
    required String value,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : settingKey = Value(settingKey),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<Setting> custom({
    Expression<String>? settingKey,
    Expression<String>? value,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'setting_key': settingKey,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? settingKey,
    Value<String>? value,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      settingKey: settingKey ?? this.settingKey,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $PrescriptionsTable prescriptions = $PrescriptionsTable(this);
  late final $DoseSchedulesTable doseSchedules = $DoseSchedulesTable(this);
  late final $DoseLogsTable doseLogs = $DoseLogsTable(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medications,
    prescriptions,
    doseSchedules,
    doseLogs,
    profiles,
    settings,
  ];
}

typedef $$MedicationsTableCreateCompanionBuilder =
    MedicationsCompanion Function({
      required String id,
      required String name,
      Value<String?> dci,
      required String dosage,
      required String form,
      Value<String> route,
      Value<String?> cipCode,
      Value<String?> atcCode,
      Value<String?> manufacturer,
      Value<bool> isPrescriptionOnly,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$MedicationsTableUpdateCompanionBuilder =
    MedicationsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> dci,
      Value<String> dosage,
      Value<String> form,
      Value<String> route,
      Value<String?> cipCode,
      Value<String?> atcCode,
      Value<String?> manufacturer,
      Value<bool> isPrescriptionOnly,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dci => $composableBuilder(
    column: $table.dci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cipCode => $composableBuilder(
    column: $table.cipCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atcCode => $composableBuilder(
    column: $table.atcCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrescriptionOnly => $composableBuilder(
    column: $table.isPrescriptionOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dci => $composableBuilder(
    column: $table.dci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cipCode => $composableBuilder(
    column: $table.cipCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atcCode => $composableBuilder(
    column: $table.atcCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrescriptionOnly => $composableBuilder(
    column: $table.isPrescriptionOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get dci =>
      $composableBuilder(column: $table.dci, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get cipCode =>
      $composableBuilder(column: $table.cipCode, builder: (column) => column);

  GeneratedColumn<String> get atcCode =>
      $composableBuilder(column: $table.atcCode, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPrescriptionOnly => $composableBuilder(
    column: $table.isPrescriptionOnly,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MedicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTable,
          Medication,
          $$MedicationsTableFilterComposer,
          $$MedicationsTableOrderingComposer,
          $$MedicationsTableAnnotationComposer,
          $$MedicationsTableCreateCompanionBuilder,
          $$MedicationsTableUpdateCompanionBuilder,
          (
            Medication,
            BaseReferences<_$AppDatabase, $MedicationsTable, Medication>,
          ),
          Medication,
          PrefetchHooks Function()
        > {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> dci = const Value.absent(),
                Value<String> dosage = const Value.absent(),
                Value<String> form = const Value.absent(),
                Value<String> route = const Value.absent(),
                Value<String?> cipCode = const Value.absent(),
                Value<String?> atcCode = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<bool> isPrescriptionOnly = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion(
                id: id,
                name: name,
                dci: dci,
                dosage: dosage,
                form: form,
                route: route,
                cipCode: cipCode,
                atcCode: atcCode,
                manufacturer: manufacturer,
                isPrescriptionOnly: isPrescriptionOnly,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> dci = const Value.absent(),
                required String dosage,
                required String form,
                Value<String> route = const Value.absent(),
                Value<String?> cipCode = const Value.absent(),
                Value<String?> atcCode = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<bool> isPrescriptionOnly = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion.insert(
                id: id,
                name: name,
                dci: dci,
                dosage: dosage,
                form: form,
                route: route,
                cipCode: cipCode,
                atcCode: atcCode,
                manufacturer: manufacturer,
                isPrescriptionOnly: isPrescriptionOnly,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTable,
      Medication,
      $$MedicationsTableFilterComposer,
      $$MedicationsTableOrderingComposer,
      $$MedicationsTableAnnotationComposer,
      $$MedicationsTableCreateCompanionBuilder,
      $$MedicationsTableUpdateCompanionBuilder,
      (
        Medication,
        BaseReferences<_$AppDatabase, $MedicationsTable, Medication>,
      ),
      Medication,
      PrefetchHooks Function()
    >;
typedef $$PrescriptionsTableCreateCompanionBuilder =
    PrescriptionsCompanion Function({
      required String id,
      Value<String> profileId,
      required String medicationId,
      required String medicationName,
      Value<String?> medicationDci,
      required String medicationDosage,
      required String medicationForm,
      Value<String> medicationRoute,
      required double doseQuantity,
      required String doseUnit,
      required String frequencyType,
      required String frequencyConfig,
      Value<int> windowBeforeMinutes,
      Value<int> windowAfterMinutes,
      required int startDate,
      Value<int?> endDate,
      Value<String?> instructions,
      Value<int> priority,
      Value<bool> isActive,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$PrescriptionsTableUpdateCompanionBuilder =
    PrescriptionsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> medicationId,
      Value<String> medicationName,
      Value<String?> medicationDci,
      Value<String> medicationDosage,
      Value<String> medicationForm,
      Value<String> medicationRoute,
      Value<double> doseQuantity,
      Value<String> doseUnit,
      Value<String> frequencyType,
      Value<String> frequencyConfig,
      Value<int> windowBeforeMinutes,
      Value<int> windowAfterMinutes,
      Value<int> startDate,
      Value<int?> endDate,
      Value<String?> instructions,
      Value<int> priority,
      Value<bool> isActive,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$PrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationName => $composableBuilder(
    column: $table.medicationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationDci => $composableBuilder(
    column: $table.medicationDci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationDosage => $composableBuilder(
    column: $table.medicationDosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationForm => $composableBuilder(
    column: $table.medicationForm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationRoute => $composableBuilder(
    column: $table.medicationRoute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencyType => $composableBuilder(
    column: $table.frequencyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencyConfig => $composableBuilder(
    column: $table.frequencyConfig,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowBeforeMinutes => $composableBuilder(
    column: $table.windowBeforeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowAfterMinutes => $composableBuilder(
    column: $table.windowAfterMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationName => $composableBuilder(
    column: $table.medicationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationDci => $composableBuilder(
    column: $table.medicationDci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationDosage => $composableBuilder(
    column: $table.medicationDosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationForm => $composableBuilder(
    column: $table.medicationForm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationRoute => $composableBuilder(
    column: $table.medicationRoute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencyType => $composableBuilder(
    column: $table.frequencyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencyConfig => $composableBuilder(
    column: $table.frequencyConfig,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowBeforeMinutes => $composableBuilder(
    column: $table.windowBeforeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowAfterMinutes => $composableBuilder(
    column: $table.windowAfterMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationName => $composableBuilder(
    column: $table.medicationName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationDci => $composableBuilder(
    column: $table.medicationDci,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationDosage => $composableBuilder(
    column: $table.medicationDosage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationForm => $composableBuilder(
    column: $table.medicationForm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationRoute => $composableBuilder(
    column: $table.medicationRoute,
    builder: (column) => column,
  );

  GeneratedColumn<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doseUnit =>
      $composableBuilder(column: $table.doseUnit, builder: (column) => column);

  GeneratedColumn<String> get frequencyType => $composableBuilder(
    column: $table.frequencyType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequencyConfig => $composableBuilder(
    column: $table.frequencyConfig,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowBeforeMinutes => $composableBuilder(
    column: $table.windowBeforeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowAfterMinutes => $composableBuilder(
    column: $table.windowAfterMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PrescriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrescriptionsTable,
          Prescription,
          $$PrescriptionsTableFilterComposer,
          $$PrescriptionsTableOrderingComposer,
          $$PrescriptionsTableAnnotationComposer,
          $$PrescriptionsTableCreateCompanionBuilder,
          $$PrescriptionsTableUpdateCompanionBuilder,
          (
            Prescription,
            BaseReferences<_$AppDatabase, $PrescriptionsTable, Prescription>,
          ),
          Prescription,
          PrefetchHooks Function()
        > {
  $$PrescriptionsTableTableManager(_$AppDatabase db, $PrescriptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String> medicationName = const Value.absent(),
                Value<String?> medicationDci = const Value.absent(),
                Value<String> medicationDosage = const Value.absent(),
                Value<String> medicationForm = const Value.absent(),
                Value<String> medicationRoute = const Value.absent(),
                Value<double> doseQuantity = const Value.absent(),
                Value<String> doseUnit = const Value.absent(),
                Value<String> frequencyType = const Value.absent(),
                Value<String> frequencyConfig = const Value.absent(),
                Value<int> windowBeforeMinutes = const Value.absent(),
                Value<int> windowAfterMinutes = const Value.absent(),
                Value<int> startDate = const Value.absent(),
                Value<int?> endDate = const Value.absent(),
                Value<String?> instructions = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion(
                id: id,
                profileId: profileId,
                medicationId: medicationId,
                medicationName: medicationName,
                medicationDci: medicationDci,
                medicationDosage: medicationDosage,
                medicationForm: medicationForm,
                medicationRoute: medicationRoute,
                doseQuantity: doseQuantity,
                doseUnit: doseUnit,
                frequencyType: frequencyType,
                frequencyConfig: frequencyConfig,
                windowBeforeMinutes: windowBeforeMinutes,
                windowAfterMinutes: windowAfterMinutes,
                startDate: startDate,
                endDate: endDate,
                instructions: instructions,
                priority: priority,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> profileId = const Value.absent(),
                required String medicationId,
                required String medicationName,
                Value<String?> medicationDci = const Value.absent(),
                required String medicationDosage,
                required String medicationForm,
                Value<String> medicationRoute = const Value.absent(),
                required double doseQuantity,
                required String doseUnit,
                required String frequencyType,
                required String frequencyConfig,
                Value<int> windowBeforeMinutes = const Value.absent(),
                Value<int> windowAfterMinutes = const Value.absent(),
                required int startDate,
                Value<int?> endDate = const Value.absent(),
                Value<String?> instructions = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion.insert(
                id: id,
                profileId: profileId,
                medicationId: medicationId,
                medicationName: medicationName,
                medicationDci: medicationDci,
                medicationDosage: medicationDosage,
                medicationForm: medicationForm,
                medicationRoute: medicationRoute,
                doseQuantity: doseQuantity,
                doseUnit: doseUnit,
                frequencyType: frequencyType,
                frequencyConfig: frequencyConfig,
                windowBeforeMinutes: windowBeforeMinutes,
                windowAfterMinutes: windowAfterMinutes,
                startDate: startDate,
                endDate: endDate,
                instructions: instructions,
                priority: priority,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrescriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrescriptionsTable,
      Prescription,
      $$PrescriptionsTableFilterComposer,
      $$PrescriptionsTableOrderingComposer,
      $$PrescriptionsTableAnnotationComposer,
      $$PrescriptionsTableCreateCompanionBuilder,
      $$PrescriptionsTableUpdateCompanionBuilder,
      (
        Prescription,
        BaseReferences<_$AppDatabase, $PrescriptionsTable, Prescription>,
      ),
      Prescription,
      PrefetchHooks Function()
    >;
typedef $$DoseSchedulesTableCreateCompanionBuilder =
    DoseSchedulesCompanion Function({
      required String id,
      required String prescriptionId,
      required int scheduledAt,
      Value<String> status,
      Value<double?> actualQuantity,
      Value<String?> actualUnit,
      Value<int?> takenAt,
      Value<String?> source,
      Value<String?> note,
      Value<int?> effectRating,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> notificationIds,
      Value<bool> isRecurringInstance,
      Value<String?> recurrenceRule,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$DoseSchedulesTableUpdateCompanionBuilder =
    DoseSchedulesCompanion Function({
      Value<String> id,
      Value<String> prescriptionId,
      Value<int> scheduledAt,
      Value<String> status,
      Value<double?> actualQuantity,
      Value<String?> actualUnit,
      Value<int?> takenAt,
      Value<String?> source,
      Value<String?> note,
      Value<int?> effectRating,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> notificationIds,
      Value<bool> isRecurringInstance,
      Value<String?> recurrenceRule,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$DoseSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $DoseSchedulesTable> {
  $$DoseSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notificationIds => $composableBuilder(
    column: $table.notificationIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecurringInstance => $composableBuilder(
    column: $table.isRecurringInstance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoseSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseSchedulesTable> {
  $$DoseSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notificationIds => $composableBuilder(
    column: $table.notificationIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecurringInstance => $composableBuilder(
    column: $table.isRecurringInstance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoseSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseSchedulesTable> {
  $$DoseSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get notificationIds => $composableBuilder(
    column: $table.notificationIds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRecurringInstance => $composableBuilder(
    column: $table.isRecurringInstance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DoseSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoseSchedulesTable,
          DoseSchedule,
          $$DoseSchedulesTableFilterComposer,
          $$DoseSchedulesTableOrderingComposer,
          $$DoseSchedulesTableAnnotationComposer,
          $$DoseSchedulesTableCreateCompanionBuilder,
          $$DoseSchedulesTableUpdateCompanionBuilder,
          (
            DoseSchedule,
            BaseReferences<_$AppDatabase, $DoseSchedulesTable, DoseSchedule>,
          ),
          DoseSchedule,
          PrefetchHooks Function()
        > {
  $$DoseSchedulesTableTableManager(_$AppDatabase db, $DoseSchedulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> prescriptionId = const Value.absent(),
                Value<int> scheduledAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double?> actualQuantity = const Value.absent(),
                Value<String?> actualUnit = const Value.absent(),
                Value<int?> takenAt = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> effectRating = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> notificationIds = const Value.absent(),
                Value<bool> isRecurringInstance = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoseSchedulesCompanion(
                id: id,
                prescriptionId: prescriptionId,
                scheduledAt: scheduledAt,
                status: status,
                actualQuantity: actualQuantity,
                actualUnit: actualUnit,
                takenAt: takenAt,
                source: source,
                note: note,
                effectRating: effectRating,
                latitude: latitude,
                longitude: longitude,
                notificationIds: notificationIds,
                isRecurringInstance: isRecurringInstance,
                recurrenceRule: recurrenceRule,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String prescriptionId,
                required int scheduledAt,
                Value<String> status = const Value.absent(),
                Value<double?> actualQuantity = const Value.absent(),
                Value<String?> actualUnit = const Value.absent(),
                Value<int?> takenAt = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> effectRating = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> notificationIds = const Value.absent(),
                Value<bool> isRecurringInstance = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DoseSchedulesCompanion.insert(
                id: id,
                prescriptionId: prescriptionId,
                scheduledAt: scheduledAt,
                status: status,
                actualQuantity: actualQuantity,
                actualUnit: actualUnit,
                takenAt: takenAt,
                source: source,
                note: note,
                effectRating: effectRating,
                latitude: latitude,
                longitude: longitude,
                notificationIds: notificationIds,
                isRecurringInstance: isRecurringInstance,
                recurrenceRule: recurrenceRule,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoseSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoseSchedulesTable,
      DoseSchedule,
      $$DoseSchedulesTableFilterComposer,
      $$DoseSchedulesTableOrderingComposer,
      $$DoseSchedulesTableAnnotationComposer,
      $$DoseSchedulesTableCreateCompanionBuilder,
      $$DoseSchedulesTableUpdateCompanionBuilder,
      (
        DoseSchedule,
        BaseReferences<_$AppDatabase, $DoseSchedulesTable, DoseSchedule>,
      ),
      DoseSchedule,
      PrefetchHooks Function()
    >;
typedef $$DoseLogsTableCreateCompanionBuilder =
    DoseLogsCompanion Function({
      required String id,
      required String doseScheduleId,
      required String prescriptionId,
      Value<String> profileId,
      required String status,
      required int scheduledAt,
      required int takenAt,
      required double doseQuantity,
      required String doseUnit,
      Value<double?> actualQuantity,
      Value<String?> actualUnit,
      Value<String?> note,
      Value<int?> effectRating,
      Value<double?> latitude,
      Value<double?> longitude,
      required String source,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$DoseLogsTableUpdateCompanionBuilder =
    DoseLogsCompanion Function({
      Value<String> id,
      Value<String> doseScheduleId,
      Value<String> prescriptionId,
      Value<String> profileId,
      Value<String> status,
      Value<int> scheduledAt,
      Value<int> takenAt,
      Value<double> doseQuantity,
      Value<String> doseUnit,
      Value<double?> actualQuantity,
      Value<String?> actualUnit,
      Value<String?> note,
      Value<int?> effectRating,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> source,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$DoseLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doseScheduleId => $composableBuilder(
    column: $table.doseScheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoseLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doseScheduleId => $composableBuilder(
    column: $table.doseScheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoseLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get doseScheduleId => $composableBuilder(
    column: $table.doseScheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<double> get doseQuantity => $composableBuilder(
    column: $table.doseQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doseUnit =>
      $composableBuilder(column: $table.doseUnit, builder: (column) => column);

  GeneratedColumn<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualUnit => $composableBuilder(
    column: $table.actualUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get effectRating => $composableBuilder(
    column: $table.effectRating,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DoseLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoseLogsTable,
          DoseLog,
          $$DoseLogsTableFilterComposer,
          $$DoseLogsTableOrderingComposer,
          $$DoseLogsTableAnnotationComposer,
          $$DoseLogsTableCreateCompanionBuilder,
          $$DoseLogsTableUpdateCompanionBuilder,
          (DoseLog, BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLog>),
          DoseLog,
          PrefetchHooks Function()
        > {
  $$DoseLogsTableTableManager(_$AppDatabase db, $DoseLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> doseScheduleId = const Value.absent(),
                Value<String> prescriptionId = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> scheduledAt = const Value.absent(),
                Value<int> takenAt = const Value.absent(),
                Value<double> doseQuantity = const Value.absent(),
                Value<String> doseUnit = const Value.absent(),
                Value<double?> actualQuantity = const Value.absent(),
                Value<String?> actualUnit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> effectRating = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoseLogsCompanion(
                id: id,
                doseScheduleId: doseScheduleId,
                prescriptionId: prescriptionId,
                profileId: profileId,
                status: status,
                scheduledAt: scheduledAt,
                takenAt: takenAt,
                doseQuantity: doseQuantity,
                doseUnit: doseUnit,
                actualQuantity: actualQuantity,
                actualUnit: actualUnit,
                note: note,
                effectRating: effectRating,
                latitude: latitude,
                longitude: longitude,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String doseScheduleId,
                required String prescriptionId,
                Value<String> profileId = const Value.absent(),
                required String status,
                required int scheduledAt,
                required int takenAt,
                required double doseQuantity,
                required String doseUnit,
                Value<double?> actualQuantity = const Value.absent(),
                Value<String?> actualUnit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> effectRating = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                required String source,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => DoseLogsCompanion.insert(
                id: id,
                doseScheduleId: doseScheduleId,
                prescriptionId: prescriptionId,
                profileId: profileId,
                status: status,
                scheduledAt: scheduledAt,
                takenAt: takenAt,
                doseQuantity: doseQuantity,
                doseUnit: doseUnit,
                actualQuantity: actualQuantity,
                actualUnit: actualUnit,
                note: note,
                effectRating: effectRating,
                latitude: latitude,
                longitude: longitude,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoseLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoseLogsTable,
      DoseLog,
      $$DoseLogsTableFilterComposer,
      $$DoseLogsTableOrderingComposer,
      $$DoseLogsTableAnnotationComposer,
      $$DoseLogsTableCreateCompanionBuilder,
      $$DoseLogsTableUpdateCompanionBuilder,
      (DoseLog, BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLog>),
      DoseLog,
      PrefetchHooks Function()
    >;
typedef $$ProfilesTableCreateCompanionBuilder =
    ProfilesCompanion Function({
      required String id,
      required String name,
      Value<int?> birthDate,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<String?> gender,
      Value<String> themeMode,
      Value<String> languageCode,
      Value<String?> timezoneIana,
      Value<int?> consentGivenAt,
      Value<String?> consentVersionHash,
      Value<bool> isActive,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ProfilesTableUpdateCompanionBuilder =
    ProfilesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int?> birthDate,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<String?> gender,
      Value<String> themeMode,
      Value<String> languageCode,
      Value<String?> timezoneIana,
      Value<int?> consentGivenAt,
      Value<String?> consentVersionHash,
      Value<bool> isActive,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneIana => $composableBuilder(
    column: $table.timezoneIana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consentGivenAt => $composableBuilder(
    column: $table.consentGivenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentVersionHash => $composableBuilder(
    column: $table.consentVersionHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezoneIana => $composableBuilder(
    column: $table.timezoneIana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consentGivenAt => $composableBuilder(
    column: $table.consentGivenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentVersionHash => $composableBuilder(
    column: $table.consentVersionHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timezoneIana => $composableBuilder(
    column: $table.timezoneIana,
    builder: (column) => column,
  );

  GeneratedColumn<int> get consentGivenAt => $composableBuilder(
    column: $table.consentGivenAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get consentVersionHash => $composableBuilder(
    column: $table.consentVersionHash,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> birthDate = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String?> timezoneIana = const Value.absent(),
                Value<int?> consentGivenAt = const Value.absent(),
                Value<String?> consentVersionHash = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                name: name,
                birthDate: birthDate,
                weightKg: weightKg,
                heightCm: heightCm,
                gender: gender,
                themeMode: themeMode,
                languageCode: languageCode,
                timezoneIana: timezoneIana,
                consentGivenAt: consentGivenAt,
                consentVersionHash: consentVersionHash,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int?> birthDate = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String?> timezoneIana = const Value.absent(),
                Value<int?> consentGivenAt = const Value.absent(),
                Value<String?> consentVersionHash = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                name: name,
                birthDate: birthDate,
                weightKg: weightKg,
                heightCm: heightCm,
                gender: gender,
                themeMode: themeMode,
                languageCode: languageCode,
                timezoneIana: timezoneIana,
                consentGivenAt: consentGivenAt,
                consentVersionHash: consentVersionHash,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      required String settingKey,
      required String value,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> settingKey,
      Value<String> value,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> settingKey = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(
                settingKey: settingKey,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String settingKey,
                required String value,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                settingKey: settingKey,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$PrescriptionsTableTableManager get prescriptions =>
      $$PrescriptionsTableTableManager(_db, _db.prescriptions);
  $$DoseSchedulesTableTableManager get doseSchedules =>
      $$DoseSchedulesTableTableManager(_db, _db.doseSchedules);
  $$DoseLogsTableTableManager get doseLogs =>
      $$DoseLogsTableTableManager(_db, _db.doseLogs);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
