// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prescription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DoseWindow {

 int get beforeMinutes; int get afterMinutes;
/// Create a copy of DoseWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoseWindowCopyWith<DoseWindow> get copyWith => _$DoseWindowCopyWithImpl<DoseWindow>(this as DoseWindow, _$identity);

  /// Serializes this DoseWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoseWindow&&(identical(other.beforeMinutes, beforeMinutes) || other.beforeMinutes == beforeMinutes)&&(identical(other.afterMinutes, afterMinutes) || other.afterMinutes == afterMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,beforeMinutes,afterMinutes);

@override
String toString() {
  return 'DoseWindow(beforeMinutes: $beforeMinutes, afterMinutes: $afterMinutes)';
}


}

/// @nodoc
abstract mixin class $DoseWindowCopyWith<$Res>  {
  factory $DoseWindowCopyWith(DoseWindow value, $Res Function(DoseWindow) _then) = _$DoseWindowCopyWithImpl;
@useResult
$Res call({
 int beforeMinutes, int afterMinutes
});




}
/// @nodoc
class _$DoseWindowCopyWithImpl<$Res>
    implements $DoseWindowCopyWith<$Res> {
  _$DoseWindowCopyWithImpl(this._self, this._then);

  final DoseWindow _self;
  final $Res Function(DoseWindow) _then;

/// Create a copy of DoseWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? beforeMinutes = null,Object? afterMinutes = null,}) {
  return _then(_self.copyWith(
beforeMinutes: null == beforeMinutes ? _self.beforeMinutes : beforeMinutes // ignore: cast_nullable_to_non_nullable
as int,afterMinutes: null == afterMinutes ? _self.afterMinutes : afterMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DoseWindow].
extension DoseWindowPatterns on DoseWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoseWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoseWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoseWindow value)  $default,){
final _that = this;
switch (_that) {
case _DoseWindow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoseWindow value)?  $default,){
final _that = this;
switch (_that) {
case _DoseWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int beforeMinutes,  int afterMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoseWindow() when $default != null:
return $default(_that.beforeMinutes,_that.afterMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int beforeMinutes,  int afterMinutes)  $default,) {final _that = this;
switch (_that) {
case _DoseWindow():
return $default(_that.beforeMinutes,_that.afterMinutes);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int beforeMinutes,  int afterMinutes)?  $default,) {final _that = this;
switch (_that) {
case _DoseWindow() when $default != null:
return $default(_that.beforeMinutes,_that.afterMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoseWindow implements DoseWindow {
  const _DoseWindow({this.beforeMinutes = 30, this.afterMinutes = 60});
  factory _DoseWindow.fromJson(Map<String, dynamic> json) => _$DoseWindowFromJson(json);

@override@JsonKey() final  int beforeMinutes;
@override@JsonKey() final  int afterMinutes;

/// Create a copy of DoseWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoseWindowCopyWith<_DoseWindow> get copyWith => __$DoseWindowCopyWithImpl<_DoseWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoseWindowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoseWindow&&(identical(other.beforeMinutes, beforeMinutes) || other.beforeMinutes == beforeMinutes)&&(identical(other.afterMinutes, afterMinutes) || other.afterMinutes == afterMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,beforeMinutes,afterMinutes);

@override
String toString() {
  return 'DoseWindow(beforeMinutes: $beforeMinutes, afterMinutes: $afterMinutes)';
}


}

/// @nodoc
abstract mixin class _$DoseWindowCopyWith<$Res> implements $DoseWindowCopyWith<$Res> {
  factory _$DoseWindowCopyWith(_DoseWindow value, $Res Function(_DoseWindow) _then) = __$DoseWindowCopyWithImpl;
@override @useResult
$Res call({
 int beforeMinutes, int afterMinutes
});




}
/// @nodoc
class __$DoseWindowCopyWithImpl<$Res>
    implements _$DoseWindowCopyWith<$Res> {
  __$DoseWindowCopyWithImpl(this._self, this._then);

  final _DoseWindow _self;
  final $Res Function(_DoseWindow) _then;

/// Create a copy of DoseWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? beforeMinutes = null,Object? afterMinutes = null,}) {
  return _then(_DoseWindow(
beforeMinutes: null == beforeMinutes ? _self.beforeMinutes : beforeMinutes // ignore: cast_nullable_to_non_nullable
as int,afterMinutes: null == afterMinutes ? _self.afterMinutes : afterMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Prescription {

 String get id; String get profileId; String get medicationId; String get medicationName; String? get medicationDci; String get medicationDosage; String get medicationForm; String get medicationRoute; double get doseQuantity; String get doseUnit; FrequencyConfig get frequencyConfig; DoseWindow get doseWindow; DateTime get startDate; DateTime? get endDate; String? get instructions; PrescriptionPriority get priority; bool get isActive; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrescriptionCopyWith<Prescription> get copyWith => _$PrescriptionCopyWithImpl<Prescription>(this as Prescription, _$identity);

  /// Serializes this Prescription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Prescription&&(identical(other.id, id) || other.id == id)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.medicationId, medicationId) || other.medicationId == medicationId)&&(identical(other.medicationName, medicationName) || other.medicationName == medicationName)&&(identical(other.medicationDci, medicationDci) || other.medicationDci == medicationDci)&&(identical(other.medicationDosage, medicationDosage) || other.medicationDosage == medicationDosage)&&(identical(other.medicationForm, medicationForm) || other.medicationForm == medicationForm)&&(identical(other.medicationRoute, medicationRoute) || other.medicationRoute == medicationRoute)&&(identical(other.doseQuantity, doseQuantity) || other.doseQuantity == doseQuantity)&&(identical(other.doseUnit, doseUnit) || other.doseUnit == doseUnit)&&(identical(other.frequencyConfig, frequencyConfig) || other.frequencyConfig == frequencyConfig)&&(identical(other.doseWindow, doseWindow) || other.doseWindow == doseWindow)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,profileId,medicationId,medicationName,medicationDci,medicationDosage,medicationForm,medicationRoute,doseQuantity,doseUnit,frequencyConfig,doseWindow,startDate,endDate,instructions,priority,isActive,createdAt,updatedAt]);

@override
String toString() {
  return 'Prescription(id: $id, profileId: $profileId, medicationId: $medicationId, medicationName: $medicationName, medicationDci: $medicationDci, medicationDosage: $medicationDosage, medicationForm: $medicationForm, medicationRoute: $medicationRoute, doseQuantity: $doseQuantity, doseUnit: $doseUnit, frequencyConfig: $frequencyConfig, doseWindow: $doseWindow, startDate: $startDate, endDate: $endDate, instructions: $instructions, priority: $priority, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $PrescriptionCopyWith<$Res>  {
  factory $PrescriptionCopyWith(Prescription value, $Res Function(Prescription) _then) = _$PrescriptionCopyWithImpl;
@useResult
$Res call({
 String id, String profileId, String medicationId, String medicationName, String? medicationDci, String medicationDosage, String medicationForm, String medicationRoute, double doseQuantity, String doseUnit, FrequencyConfig frequencyConfig, DoseWindow doseWindow, DateTime startDate, DateTime? endDate, String? instructions, PrescriptionPriority priority, bool isActive, DateTime createdAt, DateTime updatedAt
});


$FrequencyConfigCopyWith<$Res> get frequencyConfig;$DoseWindowCopyWith<$Res> get doseWindow;

}
/// @nodoc
class _$PrescriptionCopyWithImpl<$Res>
    implements $PrescriptionCopyWith<$Res> {
  _$PrescriptionCopyWithImpl(this._self, this._then);

  final Prescription _self;
  final $Res Function(Prescription) _then;

/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? profileId = null,Object? medicationId = null,Object? medicationName = null,Object? medicationDci = freezed,Object? medicationDosage = null,Object? medicationForm = null,Object? medicationRoute = null,Object? doseQuantity = null,Object? doseUnit = null,Object? frequencyConfig = null,Object? doseWindow = null,Object? startDate = null,Object? endDate = freezed,Object? instructions = freezed,Object? priority = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,medicationId: null == medicationId ? _self.medicationId : medicationId // ignore: cast_nullable_to_non_nullable
as String,medicationName: null == medicationName ? _self.medicationName : medicationName // ignore: cast_nullable_to_non_nullable
as String,medicationDci: freezed == medicationDci ? _self.medicationDci : medicationDci // ignore: cast_nullable_to_non_nullable
as String?,medicationDosage: null == medicationDosage ? _self.medicationDosage : medicationDosage // ignore: cast_nullable_to_non_nullable
as String,medicationForm: null == medicationForm ? _self.medicationForm : medicationForm // ignore: cast_nullable_to_non_nullable
as String,medicationRoute: null == medicationRoute ? _self.medicationRoute : medicationRoute // ignore: cast_nullable_to_non_nullable
as String,doseQuantity: null == doseQuantity ? _self.doseQuantity : doseQuantity // ignore: cast_nullable_to_non_nullable
as double,doseUnit: null == doseUnit ? _self.doseUnit : doseUnit // ignore: cast_nullable_to_non_nullable
as String,frequencyConfig: null == frequencyConfig ? _self.frequencyConfig : frequencyConfig // ignore: cast_nullable_to_non_nullable
as FrequencyConfig,doseWindow: null == doseWindow ? _self.doseWindow : doseWindow // ignore: cast_nullable_to_non_nullable
as DoseWindow,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as PrescriptionPriority,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FrequencyConfigCopyWith<$Res> get frequencyConfig {
  
  return $FrequencyConfigCopyWith<$Res>(_self.frequencyConfig, (value) {
    return _then(_self.copyWith(frequencyConfig: value));
  });
}/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoseWindowCopyWith<$Res> get doseWindow {
  
  return $DoseWindowCopyWith<$Res>(_self.doseWindow, (value) {
    return _then(_self.copyWith(doseWindow: value));
  });
}
}


/// Adds pattern-matching-related methods to [Prescription].
extension PrescriptionPatterns on Prescription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Prescription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Prescription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Prescription value)  $default,){
final _that = this;
switch (_that) {
case _Prescription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Prescription value)?  $default,){
final _that = this;
switch (_that) {
case _Prescription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String profileId,  String medicationId,  String medicationName,  String? medicationDci,  String medicationDosage,  String medicationForm,  String medicationRoute,  double doseQuantity,  String doseUnit,  FrequencyConfig frequencyConfig,  DoseWindow doseWindow,  DateTime startDate,  DateTime? endDate,  String? instructions,  PrescriptionPriority priority,  bool isActive,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Prescription() when $default != null:
return $default(_that.id,_that.profileId,_that.medicationId,_that.medicationName,_that.medicationDci,_that.medicationDosage,_that.medicationForm,_that.medicationRoute,_that.doseQuantity,_that.doseUnit,_that.frequencyConfig,_that.doseWindow,_that.startDate,_that.endDate,_that.instructions,_that.priority,_that.isActive,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String profileId,  String medicationId,  String medicationName,  String? medicationDci,  String medicationDosage,  String medicationForm,  String medicationRoute,  double doseQuantity,  String doseUnit,  FrequencyConfig frequencyConfig,  DoseWindow doseWindow,  DateTime startDate,  DateTime? endDate,  String? instructions,  PrescriptionPriority priority,  bool isActive,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Prescription():
return $default(_that.id,_that.profileId,_that.medicationId,_that.medicationName,_that.medicationDci,_that.medicationDosage,_that.medicationForm,_that.medicationRoute,_that.doseQuantity,_that.doseUnit,_that.frequencyConfig,_that.doseWindow,_that.startDate,_that.endDate,_that.instructions,_that.priority,_that.isActive,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String profileId,  String medicationId,  String medicationName,  String? medicationDci,  String medicationDosage,  String medicationForm,  String medicationRoute,  double doseQuantity,  String doseUnit,  FrequencyConfig frequencyConfig,  DoseWindow doseWindow,  DateTime startDate,  DateTime? endDate,  String? instructions,  PrescriptionPriority priority,  bool isActive,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Prescription() when $default != null:
return $default(_that.id,_that.profileId,_that.medicationId,_that.medicationName,_that.medicationDci,_that.medicationDosage,_that.medicationForm,_that.medicationRoute,_that.doseQuantity,_that.doseUnit,_that.frequencyConfig,_that.doseWindow,_that.startDate,_that.endDate,_that.instructions,_that.priority,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Prescription implements Prescription {
  const _Prescription({required this.id, this.profileId = 'self', required this.medicationId, required this.medicationName, this.medicationDci, required this.medicationDosage, required this.medicationForm, this.medicationRoute = 'oral', this.doseQuantity = 1.0, required this.doseUnit, required this.frequencyConfig, this.doseWindow = const DoseWindow(), required this.startDate, this.endDate, this.instructions, this.priority = PrescriptionPriority.normal, this.isActive = true, required this.createdAt, required this.updatedAt});
  factory _Prescription.fromJson(Map<String, dynamic> json) => _$PrescriptionFromJson(json);

@override final  String id;
@override@JsonKey() final  String profileId;
@override final  String medicationId;
@override final  String medicationName;
@override final  String? medicationDci;
@override final  String medicationDosage;
@override final  String medicationForm;
@override@JsonKey() final  String medicationRoute;
@override@JsonKey() final  double doseQuantity;
@override final  String doseUnit;
@override final  FrequencyConfig frequencyConfig;
@override@JsonKey() final  DoseWindow doseWindow;
@override final  DateTime startDate;
@override final  DateTime? endDate;
@override final  String? instructions;
@override@JsonKey() final  PrescriptionPriority priority;
@override@JsonKey() final  bool isActive;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrescriptionCopyWith<_Prescription> get copyWith => __$PrescriptionCopyWithImpl<_Prescription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrescriptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Prescription&&(identical(other.id, id) || other.id == id)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.medicationId, medicationId) || other.medicationId == medicationId)&&(identical(other.medicationName, medicationName) || other.medicationName == medicationName)&&(identical(other.medicationDci, medicationDci) || other.medicationDci == medicationDci)&&(identical(other.medicationDosage, medicationDosage) || other.medicationDosage == medicationDosage)&&(identical(other.medicationForm, medicationForm) || other.medicationForm == medicationForm)&&(identical(other.medicationRoute, medicationRoute) || other.medicationRoute == medicationRoute)&&(identical(other.doseQuantity, doseQuantity) || other.doseQuantity == doseQuantity)&&(identical(other.doseUnit, doseUnit) || other.doseUnit == doseUnit)&&(identical(other.frequencyConfig, frequencyConfig) || other.frequencyConfig == frequencyConfig)&&(identical(other.doseWindow, doseWindow) || other.doseWindow == doseWindow)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,profileId,medicationId,medicationName,medicationDci,medicationDosage,medicationForm,medicationRoute,doseQuantity,doseUnit,frequencyConfig,doseWindow,startDate,endDate,instructions,priority,isActive,createdAt,updatedAt]);

@override
String toString() {
  return 'Prescription(id: $id, profileId: $profileId, medicationId: $medicationId, medicationName: $medicationName, medicationDci: $medicationDci, medicationDosage: $medicationDosage, medicationForm: $medicationForm, medicationRoute: $medicationRoute, doseQuantity: $doseQuantity, doseUnit: $doseUnit, frequencyConfig: $frequencyConfig, doseWindow: $doseWindow, startDate: $startDate, endDate: $endDate, instructions: $instructions, priority: $priority, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PrescriptionCopyWith<$Res> implements $PrescriptionCopyWith<$Res> {
  factory _$PrescriptionCopyWith(_Prescription value, $Res Function(_Prescription) _then) = __$PrescriptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String profileId, String medicationId, String medicationName, String? medicationDci, String medicationDosage, String medicationForm, String medicationRoute, double doseQuantity, String doseUnit, FrequencyConfig frequencyConfig, DoseWindow doseWindow, DateTime startDate, DateTime? endDate, String? instructions, PrescriptionPriority priority, bool isActive, DateTime createdAt, DateTime updatedAt
});


@override $FrequencyConfigCopyWith<$Res> get frequencyConfig;@override $DoseWindowCopyWith<$Res> get doseWindow;

}
/// @nodoc
class __$PrescriptionCopyWithImpl<$Res>
    implements _$PrescriptionCopyWith<$Res> {
  __$PrescriptionCopyWithImpl(this._self, this._then);

  final _Prescription _self;
  final $Res Function(_Prescription) _then;

/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? profileId = null,Object? medicationId = null,Object? medicationName = null,Object? medicationDci = freezed,Object? medicationDosage = null,Object? medicationForm = null,Object? medicationRoute = null,Object? doseQuantity = null,Object? doseUnit = null,Object? frequencyConfig = null,Object? doseWindow = null,Object? startDate = null,Object? endDate = freezed,Object? instructions = freezed,Object? priority = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Prescription(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,medicationId: null == medicationId ? _self.medicationId : medicationId // ignore: cast_nullable_to_non_nullable
as String,medicationName: null == medicationName ? _self.medicationName : medicationName // ignore: cast_nullable_to_non_nullable
as String,medicationDci: freezed == medicationDci ? _self.medicationDci : medicationDci // ignore: cast_nullable_to_non_nullable
as String?,medicationDosage: null == medicationDosage ? _self.medicationDosage : medicationDosage // ignore: cast_nullable_to_non_nullable
as String,medicationForm: null == medicationForm ? _self.medicationForm : medicationForm // ignore: cast_nullable_to_non_nullable
as String,medicationRoute: null == medicationRoute ? _self.medicationRoute : medicationRoute // ignore: cast_nullable_to_non_nullable
as String,doseQuantity: null == doseQuantity ? _self.doseQuantity : doseQuantity // ignore: cast_nullable_to_non_nullable
as double,doseUnit: null == doseUnit ? _self.doseUnit : doseUnit // ignore: cast_nullable_to_non_nullable
as String,frequencyConfig: null == frequencyConfig ? _self.frequencyConfig : frequencyConfig // ignore: cast_nullable_to_non_nullable
as FrequencyConfig,doseWindow: null == doseWindow ? _self.doseWindow : doseWindow // ignore: cast_nullable_to_non_nullable
as DoseWindow,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as PrescriptionPriority,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FrequencyConfigCopyWith<$Res> get frequencyConfig {
  
  return $FrequencyConfigCopyWith<$Res>(_self.frequencyConfig, (value) {
    return _then(_self.copyWith(frequencyConfig: value));
  });
}/// Create a copy of Prescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoseWindowCopyWith<$Res> get doseWindow {
  
  return $DoseWindowCopyWith<$Res>(_self.doseWindow, (value) {
    return _then(_self.copyWith(doseWindow: value));
  });
}
}

// dart format on
