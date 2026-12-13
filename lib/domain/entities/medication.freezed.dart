// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Medication {

 String get id;// UUID
 String get name;// Nom commercial
 String get dci;// Dénomination commune internationale (INN)
 String get dosage;// ex: "500mg", "10mL"
 MedicationForm get form; AdministrationRoute get route; String? get cipCode;// Code CIP / EAN13 (scan)
 String? get atcCode;// Classification ATC
 String? get manufacturer; bool get isPrescriptionOnly; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicationCopyWith<Medication> get copyWith => _$MedicationCopyWithImpl<Medication>(this as Medication, _$identity);

  /// Serializes this Medication to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Medication&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.dci, dci) || other.dci == dci)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.form, form) || other.form == form)&&(identical(other.route, route) || other.route == route)&&(identical(other.cipCode, cipCode) || other.cipCode == cipCode)&&(identical(other.atcCode, atcCode) || other.atcCode == atcCode)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.isPrescriptionOnly, isPrescriptionOnly) || other.isPrescriptionOnly == isPrescriptionOnly)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,dci,dosage,form,route,cipCode,atcCode,manufacturer,isPrescriptionOnly,createdAt,updatedAt);

@override
String toString() {
  return 'Medication(id: $id, name: $name, dci: $dci, dosage: $dosage, form: $form, route: $route, cipCode: $cipCode, atcCode: $atcCode, manufacturer: $manufacturer, isPrescriptionOnly: $isPrescriptionOnly, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MedicationCopyWith<$Res>  {
  factory $MedicationCopyWith(Medication value, $Res Function(Medication) _then) = _$MedicationCopyWithImpl;
@useResult
$Res call({
 String id, String name, String dci, String dosage, MedicationForm form, AdministrationRoute route, String? cipCode, String? atcCode, String? manufacturer, bool isPrescriptionOnly, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$MedicationCopyWithImpl<$Res>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._self, this._then);

  final Medication _self;
  final $Res Function(Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? dci = null,Object? dosage = null,Object? form = null,Object? route = null,Object? cipCode = freezed,Object? atcCode = freezed,Object? manufacturer = freezed,Object? isPrescriptionOnly = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dci: null == dci ? _self.dci : dci // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as MedicationForm,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as AdministrationRoute,cipCode: freezed == cipCode ? _self.cipCode : cipCode // ignore: cast_nullable_to_non_nullable
as String?,atcCode: freezed == atcCode ? _self.atcCode : atcCode // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,isPrescriptionOnly: null == isPrescriptionOnly ? _self.isPrescriptionOnly : isPrescriptionOnly // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Medication].
extension MedicationPatterns on Medication {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Medication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Medication value)  $default,){
final _that = this;
switch (_that) {
case _Medication():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Medication value)?  $default,){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String dci,  String dosage,  MedicationForm form,  AdministrationRoute route,  String? cipCode,  String? atcCode,  String? manufacturer,  bool isPrescriptionOnly,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.name,_that.dci,_that.dosage,_that.form,_that.route,_that.cipCode,_that.atcCode,_that.manufacturer,_that.isPrescriptionOnly,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String dci,  String dosage,  MedicationForm form,  AdministrationRoute route,  String? cipCode,  String? atcCode,  String? manufacturer,  bool isPrescriptionOnly,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Medication():
return $default(_that.id,_that.name,_that.dci,_that.dosage,_that.form,_that.route,_that.cipCode,_that.atcCode,_that.manufacturer,_that.isPrescriptionOnly,_that.createdAt,_that.updatedAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String dci,  String dosage,  MedicationForm form,  AdministrationRoute route,  String? cipCode,  String? atcCode,  String? manufacturer,  bool isPrescriptionOnly,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.name,_that.dci,_that.dosage,_that.form,_that.route,_that.cipCode,_that.atcCode,_that.manufacturer,_that.isPrescriptionOnly,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Medication implements Medication {
  const _Medication({required this.id, required this.name, required this.dci, required this.dosage, required this.form, this.route = AdministrationRoute.oral, this.cipCode, this.atcCode, this.manufacturer, this.isPrescriptionOnly = false, required this.createdAt, required this.updatedAt});
  factory _Medication.fromJson(Map<String, dynamic> json) => _$MedicationFromJson(json);

@override final  String id;
// UUID
@override final  String name;
// Nom commercial
@override final  String dci;
// Dénomination commune internationale (INN)
@override final  String dosage;
// ex: "500mg", "10mL"
@override final  MedicationForm form;
@override@JsonKey() final  AdministrationRoute route;
@override final  String? cipCode;
// Code CIP / EAN13 (scan)
@override final  String? atcCode;
// Classification ATC
@override final  String? manufacturer;
@override@JsonKey() final  bool isPrescriptionOnly;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicationCopyWith<_Medication> get copyWith => __$MedicationCopyWithImpl<_Medication>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MedicationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Medication&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.dci, dci) || other.dci == dci)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.form, form) || other.form == form)&&(identical(other.route, route) || other.route == route)&&(identical(other.cipCode, cipCode) || other.cipCode == cipCode)&&(identical(other.atcCode, atcCode) || other.atcCode == atcCode)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.isPrescriptionOnly, isPrescriptionOnly) || other.isPrescriptionOnly == isPrescriptionOnly)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,dci,dosage,form,route,cipCode,atcCode,manufacturer,isPrescriptionOnly,createdAt,updatedAt);

@override
String toString() {
  return 'Medication(id: $id, name: $name, dci: $dci, dosage: $dosage, form: $form, route: $route, cipCode: $cipCode, atcCode: $atcCode, manufacturer: $manufacturer, isPrescriptionOnly: $isPrescriptionOnly, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MedicationCopyWith<$Res> implements $MedicationCopyWith<$Res> {
  factory _$MedicationCopyWith(_Medication value, $Res Function(_Medication) _then) = __$MedicationCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String dci, String dosage, MedicationForm form, AdministrationRoute route, String? cipCode, String? atcCode, String? manufacturer, bool isPrescriptionOnly, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$MedicationCopyWithImpl<$Res>
    implements _$MedicationCopyWith<$Res> {
  __$MedicationCopyWithImpl(this._self, this._then);

  final _Medication _self;
  final $Res Function(_Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? dci = null,Object? dosage = null,Object? form = null,Object? route = null,Object? cipCode = freezed,Object? atcCode = freezed,Object? manufacturer = freezed,Object? isPrescriptionOnly = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Medication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dci: null == dci ? _self.dci : dci // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as MedicationForm,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as AdministrationRoute,cipCode: freezed == cipCode ? _self.cipCode : cipCode // ignore: cast_nullable_to_non_nullable
as String?,atcCode: freezed == atcCode ? _self.atcCode : atcCode // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,isPrescriptionOnly: null == isPrescriptionOnly ? _self.isPrescriptionOnly : isPrescriptionOnly // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
