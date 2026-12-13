// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dose_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DoseSchedule {

 String get id; String get prescriptionId; int get scheduledAt;// epoch ms
 DoseStatus get status; double? get actualQuantity; String? get actualUnit; int? get takenAt;// epoch ms
 DoseSource? get source; String? get note; int? get effectRating;// 1-5
 double? get latitude; double? get longitude; String? get notificationIds;// JSON array
 bool get isRecurringInstance; String? get recurrenceRule; int get createdAt; int get updatedAt;
/// Create a copy of DoseSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoseScheduleCopyWith<DoseSchedule> get copyWith => _$DoseScheduleCopyWithImpl<DoseSchedule>(this as DoseSchedule, _$identity);

  /// Serializes this DoseSchedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoseSchedule&&(identical(other.id, id) || other.id == id)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.actualUnit, actualUnit) || other.actualUnit == actualUnit)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.notificationIds, notificationIds) || other.notificationIds == notificationIds)&&(identical(other.isRecurringInstance, isRecurringInstance) || other.isRecurringInstance == isRecurringInstance)&&(identical(other.recurrenceRule, recurrenceRule) || other.recurrenceRule == recurrenceRule)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,prescriptionId,scheduledAt,status,actualQuantity,actualUnit,takenAt,source,note,effectRating,latitude,longitude,notificationIds,isRecurringInstance,recurrenceRule,createdAt,updatedAt);

@override
String toString() {
  return 'DoseSchedule(id: $id, prescriptionId: $prescriptionId, scheduledAt: $scheduledAt, status: $status, actualQuantity: $actualQuantity, actualUnit: $actualUnit, takenAt: $takenAt, source: $source, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, notificationIds: $notificationIds, isRecurringInstance: $isRecurringInstance, recurrenceRule: $recurrenceRule, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $DoseScheduleCopyWith<$Res>  {
  factory $DoseScheduleCopyWith(DoseSchedule value, $Res Function(DoseSchedule) _then) = _$DoseScheduleCopyWithImpl;
@useResult
$Res call({
 String id, String prescriptionId, int scheduledAt, DoseStatus status, double? actualQuantity, String? actualUnit, int? takenAt, DoseSource? source, String? note, int? effectRating, double? latitude, double? longitude, String? notificationIds, bool isRecurringInstance, String? recurrenceRule, int createdAt, int updatedAt
});




}
/// @nodoc
class _$DoseScheduleCopyWithImpl<$Res>
    implements $DoseScheduleCopyWith<$Res> {
  _$DoseScheduleCopyWithImpl(this._self, this._then);

  final DoseSchedule _self;
  final $Res Function(DoseSchedule) _then;

/// Create a copy of DoseSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? prescriptionId = null,Object? scheduledAt = null,Object? status = null,Object? actualQuantity = freezed,Object? actualUnit = freezed,Object? takenAt = freezed,Object? source = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? notificationIds = freezed,Object? isRecurringInstance = null,Object? recurrenceRule = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as double?,actualUnit: freezed == actualUnit ? _self.actualUnit : actualUnit // ignore: cast_nullable_to_non_nullable
as String?,takenAt: freezed == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,notificationIds: freezed == notificationIds ? _self.notificationIds : notificationIds // ignore: cast_nullable_to_non_nullable
as String?,isRecurringInstance: null == isRecurringInstance ? _self.isRecurringInstance : isRecurringInstance // ignore: cast_nullable_to_non_nullable
as bool,recurrenceRule: freezed == recurrenceRule ? _self.recurrenceRule : recurrenceRule // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DoseSchedule].
extension DoseSchedulePatterns on DoseSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoseSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoseSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoseSchedule value)  $default,){
final _that = this;
switch (_that) {
case _DoseSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoseSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _DoseSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String prescriptionId,  int scheduledAt,  DoseStatus status,  double? actualQuantity,  String? actualUnit,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  String? notificationIds,  bool isRecurringInstance,  String? recurrenceRule,  int createdAt,  int updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoseSchedule() when $default != null:
return $default(_that.id,_that.prescriptionId,_that.scheduledAt,_that.status,_that.actualQuantity,_that.actualUnit,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.notificationIds,_that.isRecurringInstance,_that.recurrenceRule,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String prescriptionId,  int scheduledAt,  DoseStatus status,  double? actualQuantity,  String? actualUnit,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  String? notificationIds,  bool isRecurringInstance,  String? recurrenceRule,  int createdAt,  int updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DoseSchedule():
return $default(_that.id,_that.prescriptionId,_that.scheduledAt,_that.status,_that.actualQuantity,_that.actualUnit,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.notificationIds,_that.isRecurringInstance,_that.recurrenceRule,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String prescriptionId,  int scheduledAt,  DoseStatus status,  double? actualQuantity,  String? actualUnit,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  String? notificationIds,  bool isRecurringInstance,  String? recurrenceRule,  int createdAt,  int updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DoseSchedule() when $default != null:
return $default(_that.id,_that.prescriptionId,_that.scheduledAt,_that.status,_that.actualQuantity,_that.actualUnit,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.notificationIds,_that.isRecurringInstance,_that.recurrenceRule,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoseSchedule implements DoseSchedule {
  const _DoseSchedule({required this.id, required this.prescriptionId, required this.scheduledAt, this.status = DoseStatus.pending, this.actualQuantity, this.actualUnit, this.takenAt, this.source, this.note, this.effectRating, this.latitude, this.longitude, this.notificationIds, this.isRecurringInstance = false, this.recurrenceRule, required this.createdAt, required this.updatedAt});
  factory _DoseSchedule.fromJson(Map<String, dynamic> json) => _$DoseScheduleFromJson(json);

@override final  String id;
@override final  String prescriptionId;
@override final  int scheduledAt;
// epoch ms
@override@JsonKey() final  DoseStatus status;
@override final  double? actualQuantity;
@override final  String? actualUnit;
@override final  int? takenAt;
// epoch ms
@override final  DoseSource? source;
@override final  String? note;
@override final  int? effectRating;
// 1-5
@override final  double? latitude;
@override final  double? longitude;
@override final  String? notificationIds;
// JSON array
@override@JsonKey() final  bool isRecurringInstance;
@override final  String? recurrenceRule;
@override final  int createdAt;
@override final  int updatedAt;

/// Create a copy of DoseSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoseScheduleCopyWith<_DoseSchedule> get copyWith => __$DoseScheduleCopyWithImpl<_DoseSchedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoseScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoseSchedule&&(identical(other.id, id) || other.id == id)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.actualUnit, actualUnit) || other.actualUnit == actualUnit)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.notificationIds, notificationIds) || other.notificationIds == notificationIds)&&(identical(other.isRecurringInstance, isRecurringInstance) || other.isRecurringInstance == isRecurringInstance)&&(identical(other.recurrenceRule, recurrenceRule) || other.recurrenceRule == recurrenceRule)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,prescriptionId,scheduledAt,status,actualQuantity,actualUnit,takenAt,source,note,effectRating,latitude,longitude,notificationIds,isRecurringInstance,recurrenceRule,createdAt,updatedAt);

@override
String toString() {
  return 'DoseSchedule(id: $id, prescriptionId: $prescriptionId, scheduledAt: $scheduledAt, status: $status, actualQuantity: $actualQuantity, actualUnit: $actualUnit, takenAt: $takenAt, source: $source, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, notificationIds: $notificationIds, isRecurringInstance: $isRecurringInstance, recurrenceRule: $recurrenceRule, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DoseScheduleCopyWith<$Res> implements $DoseScheduleCopyWith<$Res> {
  factory _$DoseScheduleCopyWith(_DoseSchedule value, $Res Function(_DoseSchedule) _then) = __$DoseScheduleCopyWithImpl;
@override @useResult
$Res call({
 String id, String prescriptionId, int scheduledAt, DoseStatus status, double? actualQuantity, String? actualUnit, int? takenAt, DoseSource? source, String? note, int? effectRating, double? latitude, double? longitude, String? notificationIds, bool isRecurringInstance, String? recurrenceRule, int createdAt, int updatedAt
});




}
/// @nodoc
class __$DoseScheduleCopyWithImpl<$Res>
    implements _$DoseScheduleCopyWith<$Res> {
  __$DoseScheduleCopyWithImpl(this._self, this._then);

  final _DoseSchedule _self;
  final $Res Function(_DoseSchedule) _then;

/// Create a copy of DoseSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prescriptionId = null,Object? scheduledAt = null,Object? status = null,Object? actualQuantity = freezed,Object? actualUnit = freezed,Object? takenAt = freezed,Object? source = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? notificationIds = freezed,Object? isRecurringInstance = null,Object? recurrenceRule = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_DoseSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as double?,actualUnit: freezed == actualUnit ? _self.actualUnit : actualUnit // ignore: cast_nullable_to_non_nullable
as String?,takenAt: freezed == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,notificationIds: freezed == notificationIds ? _self.notificationIds : notificationIds // ignore: cast_nullable_to_non_nullable
as String?,isRecurringInstance: null == isRecurringInstance ? _self.isRecurringInstance : isRecurringInstance // ignore: cast_nullable_to_non_nullable
as bool,recurrenceRule: freezed == recurrenceRule ? _self.recurrenceRule : recurrenceRule // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DoseLog {

 String get id; String get doseScheduleId; String get prescriptionId; String get profileId; DoseStatus get status;// taken, skipped, partial
 int get scheduledAt; int get takenAt; double get doseQuantity; String get doseUnit; double? get actualQuantity; String? get actualUnit; String? get note; int? get effectRating;// 1-5
 double? get latitude; double? get longitude; DoseSource get source; int get createdAt;
/// Create a copy of DoseLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoseLogCopyWith<DoseLog> get copyWith => _$DoseLogCopyWithImpl<DoseLog>(this as DoseLog, _$identity);

  /// Serializes this DoseLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoseLog&&(identical(other.id, id) || other.id == id)&&(identical(other.doseScheduleId, doseScheduleId) || other.doseScheduleId == doseScheduleId)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.status, status) || other.status == status)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.doseQuantity, doseQuantity) || other.doseQuantity == doseQuantity)&&(identical(other.doseUnit, doseUnit) || other.doseUnit == doseUnit)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.actualUnit, actualUnit) || other.actualUnit == actualUnit)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.source, source) || other.source == source)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,doseScheduleId,prescriptionId,profileId,status,scheduledAt,takenAt,doseQuantity,doseUnit,actualQuantity,actualUnit,note,effectRating,latitude,longitude,source,createdAt);

@override
String toString() {
  return 'DoseLog(id: $id, doseScheduleId: $doseScheduleId, prescriptionId: $prescriptionId, profileId: $profileId, status: $status, scheduledAt: $scheduledAt, takenAt: $takenAt, doseQuantity: $doseQuantity, doseUnit: $doseUnit, actualQuantity: $actualQuantity, actualUnit: $actualUnit, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, source: $source, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $DoseLogCopyWith<$Res>  {
  factory $DoseLogCopyWith(DoseLog value, $Res Function(DoseLog) _then) = _$DoseLogCopyWithImpl;
@useResult
$Res call({
 String id, String doseScheduleId, String prescriptionId, String profileId, DoseStatus status, int scheduledAt, int takenAt, double doseQuantity, String doseUnit, double? actualQuantity, String? actualUnit, String? note, int? effectRating, double? latitude, double? longitude, DoseSource source, int createdAt
});




}
/// @nodoc
class _$DoseLogCopyWithImpl<$Res>
    implements $DoseLogCopyWith<$Res> {
  _$DoseLogCopyWithImpl(this._self, this._then);

  final DoseLog _self;
  final $Res Function(DoseLog) _then;

/// Create a copy of DoseLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? doseScheduleId = null,Object? prescriptionId = null,Object? profileId = null,Object? status = null,Object? scheduledAt = null,Object? takenAt = null,Object? doseQuantity = null,Object? doseUnit = null,Object? actualQuantity = freezed,Object? actualUnit = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? source = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,doseScheduleId: null == doseScheduleId ? _self.doseScheduleId : doseScheduleId // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int,doseQuantity: null == doseQuantity ? _self.doseQuantity : doseQuantity // ignore: cast_nullable_to_non_nullable
as double,doseUnit: null == doseUnit ? _self.doseUnit : doseUnit // ignore: cast_nullable_to_non_nullable
as String,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as double?,actualUnit: freezed == actualUnit ? _self.actualUnit : actualUnit // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DoseLog].
extension DoseLogPatterns on DoseLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoseLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoseLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoseLog value)  $default,){
final _that = this;
switch (_that) {
case _DoseLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoseLog value)?  $default,){
final _that = this;
switch (_that) {
case _DoseLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String doseScheduleId,  String prescriptionId,  String profileId,  DoseStatus status,  int scheduledAt,  int takenAt,  double doseQuantity,  String doseUnit,  double? actualQuantity,  String? actualUnit,  String? note,  int? effectRating,  double? latitude,  double? longitude,  DoseSource source,  int createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoseLog() when $default != null:
return $default(_that.id,_that.doseScheduleId,_that.prescriptionId,_that.profileId,_that.status,_that.scheduledAt,_that.takenAt,_that.doseQuantity,_that.doseUnit,_that.actualQuantity,_that.actualUnit,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.source,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String doseScheduleId,  String prescriptionId,  String profileId,  DoseStatus status,  int scheduledAt,  int takenAt,  double doseQuantity,  String doseUnit,  double? actualQuantity,  String? actualUnit,  String? note,  int? effectRating,  double? latitude,  double? longitude,  DoseSource source,  int createdAt)  $default,) {final _that = this;
switch (_that) {
case _DoseLog():
return $default(_that.id,_that.doseScheduleId,_that.prescriptionId,_that.profileId,_that.status,_that.scheduledAt,_that.takenAt,_that.doseQuantity,_that.doseUnit,_that.actualQuantity,_that.actualUnit,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.source,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String doseScheduleId,  String prescriptionId,  String profileId,  DoseStatus status,  int scheduledAt,  int takenAt,  double doseQuantity,  String doseUnit,  double? actualQuantity,  String? actualUnit,  String? note,  int? effectRating,  double? latitude,  double? longitude,  DoseSource source,  int createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DoseLog() when $default != null:
return $default(_that.id,_that.doseScheduleId,_that.prescriptionId,_that.profileId,_that.status,_that.scheduledAt,_that.takenAt,_that.doseQuantity,_that.doseUnit,_that.actualQuantity,_that.actualUnit,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.source,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoseLog implements DoseLog {
  const _DoseLog({required this.id, required this.doseScheduleId, required this.prescriptionId, this.profileId = 'self', required this.status, required this.scheduledAt, required this.takenAt, required this.doseQuantity, required this.doseUnit, this.actualQuantity, this.actualUnit, this.note, this.effectRating, this.latitude, this.longitude, required this.source, required this.createdAt});
  factory _DoseLog.fromJson(Map<String, dynamic> json) => _$DoseLogFromJson(json);

@override final  String id;
@override final  String doseScheduleId;
@override final  String prescriptionId;
@override@JsonKey() final  String profileId;
@override final  DoseStatus status;
// taken, skipped, partial
@override final  int scheduledAt;
@override final  int takenAt;
@override final  double doseQuantity;
@override final  String doseUnit;
@override final  double? actualQuantity;
@override final  String? actualUnit;
@override final  String? note;
@override final  int? effectRating;
// 1-5
@override final  double? latitude;
@override final  double? longitude;
@override final  DoseSource source;
@override final  int createdAt;

/// Create a copy of DoseLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoseLogCopyWith<_DoseLog> get copyWith => __$DoseLogCopyWithImpl<_DoseLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoseLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoseLog&&(identical(other.id, id) || other.id == id)&&(identical(other.doseScheduleId, doseScheduleId) || other.doseScheduleId == doseScheduleId)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.status, status) || other.status == status)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.doseQuantity, doseQuantity) || other.doseQuantity == doseQuantity)&&(identical(other.doseUnit, doseUnit) || other.doseUnit == doseUnit)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.actualUnit, actualUnit) || other.actualUnit == actualUnit)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.source, source) || other.source == source)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,doseScheduleId,prescriptionId,profileId,status,scheduledAt,takenAt,doseQuantity,doseUnit,actualQuantity,actualUnit,note,effectRating,latitude,longitude,source,createdAt);

@override
String toString() {
  return 'DoseLog(id: $id, doseScheduleId: $doseScheduleId, prescriptionId: $prescriptionId, profileId: $profileId, status: $status, scheduledAt: $scheduledAt, takenAt: $takenAt, doseQuantity: $doseQuantity, doseUnit: $doseUnit, actualQuantity: $actualQuantity, actualUnit: $actualUnit, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, source: $source, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DoseLogCopyWith<$Res> implements $DoseLogCopyWith<$Res> {
  factory _$DoseLogCopyWith(_DoseLog value, $Res Function(_DoseLog) _then) = __$DoseLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String doseScheduleId, String prescriptionId, String profileId, DoseStatus status, int scheduledAt, int takenAt, double doseQuantity, String doseUnit, double? actualQuantity, String? actualUnit, String? note, int? effectRating, double? latitude, double? longitude, DoseSource source, int createdAt
});




}
/// @nodoc
class __$DoseLogCopyWithImpl<$Res>
    implements _$DoseLogCopyWith<$Res> {
  __$DoseLogCopyWithImpl(this._self, this._then);

  final _DoseLog _self;
  final $Res Function(_DoseLog) _then;

/// Create a copy of DoseLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? doseScheduleId = null,Object? prescriptionId = null,Object? profileId = null,Object? status = null,Object? scheduledAt = null,Object? takenAt = null,Object? doseQuantity = null,Object? doseUnit = null,Object? actualQuantity = freezed,Object? actualUnit = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? source = null,Object? createdAt = null,}) {
  return _then(_DoseLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,doseScheduleId: null == doseScheduleId ? _self.doseScheduleId : doseScheduleId // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int,doseQuantity: null == doseQuantity ? _self.doseQuantity : doseQuantity // ignore: cast_nullable_to_non_nullable
as double,doseUnit: null == doseUnit ? _self.doseUnit : doseUnit // ignore: cast_nullable_to_non_nullable
as String,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as double?,actualUnit: freezed == actualUnit ? _self.actualUnit : actualUnit // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DoseEvent {

 String get id; String get prescriptionId; String get medicationName; String? get medicationDci; String get dosage;// ex: "1 comprimé (500mg)"
 int get scheduledAt; DoseStatus get status; int? get takenAt; DoseSource? get source; String? get note; int? get effectRating; double? get latitude; double? get longitude;// Pour affichage prochain prise
 int? get nextScheduledAt;
/// Create a copy of DoseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoseEventCopyWith<DoseEvent> get copyWith => _$DoseEventCopyWithImpl<DoseEvent>(this as DoseEvent, _$identity);

  /// Serializes this DoseEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoseEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.medicationName, medicationName) || other.medicationName == medicationName)&&(identical(other.medicationDci, medicationDci) || other.medicationDci == medicationDci)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.nextScheduledAt, nextScheduledAt) || other.nextScheduledAt == nextScheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,prescriptionId,medicationName,medicationDci,dosage,scheduledAt,status,takenAt,source,note,effectRating,latitude,longitude,nextScheduledAt);

@override
String toString() {
  return 'DoseEvent(id: $id, prescriptionId: $prescriptionId, medicationName: $medicationName, medicationDci: $medicationDci, dosage: $dosage, scheduledAt: $scheduledAt, status: $status, takenAt: $takenAt, source: $source, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, nextScheduledAt: $nextScheduledAt)';
}


}

/// @nodoc
abstract mixin class $DoseEventCopyWith<$Res>  {
  factory $DoseEventCopyWith(DoseEvent value, $Res Function(DoseEvent) _then) = _$DoseEventCopyWithImpl;
@useResult
$Res call({
 String id, String prescriptionId, String medicationName, String? medicationDci, String dosage, int scheduledAt, DoseStatus status, int? takenAt, DoseSource? source, String? note, int? effectRating, double? latitude, double? longitude, int? nextScheduledAt
});




}
/// @nodoc
class _$DoseEventCopyWithImpl<$Res>
    implements $DoseEventCopyWith<$Res> {
  _$DoseEventCopyWithImpl(this._self, this._then);

  final DoseEvent _self;
  final $Res Function(DoseEvent) _then;

/// Create a copy of DoseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? prescriptionId = null,Object? medicationName = null,Object? medicationDci = freezed,Object? dosage = null,Object? scheduledAt = null,Object? status = null,Object? takenAt = freezed,Object? source = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? nextScheduledAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,medicationName: null == medicationName ? _self.medicationName : medicationName // ignore: cast_nullable_to_non_nullable
as String,medicationDci: freezed == medicationDci ? _self.medicationDci : medicationDci // ignore: cast_nullable_to_non_nullable
as String?,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,takenAt: freezed == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,nextScheduledAt: freezed == nextScheduledAt ? _self.nextScheduledAt : nextScheduledAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DoseEvent].
extension DoseEventPatterns on DoseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoseEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoseEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoseEvent value)  $default,){
final _that = this;
switch (_that) {
case _DoseEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoseEvent value)?  $default,){
final _that = this;
switch (_that) {
case _DoseEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String prescriptionId,  String medicationName,  String? medicationDci,  String dosage,  int scheduledAt,  DoseStatus status,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  int? nextScheduledAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoseEvent() when $default != null:
return $default(_that.id,_that.prescriptionId,_that.medicationName,_that.medicationDci,_that.dosage,_that.scheduledAt,_that.status,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.nextScheduledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String prescriptionId,  String medicationName,  String? medicationDci,  String dosage,  int scheduledAt,  DoseStatus status,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  int? nextScheduledAt)  $default,) {final _that = this;
switch (_that) {
case _DoseEvent():
return $default(_that.id,_that.prescriptionId,_that.medicationName,_that.medicationDci,_that.dosage,_that.scheduledAt,_that.status,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.nextScheduledAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String prescriptionId,  String medicationName,  String? medicationDci,  String dosage,  int scheduledAt,  DoseStatus status,  int? takenAt,  DoseSource? source,  String? note,  int? effectRating,  double? latitude,  double? longitude,  int? nextScheduledAt)?  $default,) {final _that = this;
switch (_that) {
case _DoseEvent() when $default != null:
return $default(_that.id,_that.prescriptionId,_that.medicationName,_that.medicationDci,_that.dosage,_that.scheduledAt,_that.status,_that.takenAt,_that.source,_that.note,_that.effectRating,_that.latitude,_that.longitude,_that.nextScheduledAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoseEvent implements DoseEvent {
  const _DoseEvent({required this.id, required this.prescriptionId, required this.medicationName, this.medicationDci, required this.dosage, required this.scheduledAt, this.status = DoseStatus.pending, this.takenAt, this.source, this.note, this.effectRating, this.latitude, this.longitude, this.nextScheduledAt});
  factory _DoseEvent.fromJson(Map<String, dynamic> json) => _$DoseEventFromJson(json);

@override final  String id;
@override final  String prescriptionId;
@override final  String medicationName;
@override final  String? medicationDci;
@override final  String dosage;
// ex: "1 comprimé (500mg)"
@override final  int scheduledAt;
@override@JsonKey() final  DoseStatus status;
@override final  int? takenAt;
@override final  DoseSource? source;
@override final  String? note;
@override final  int? effectRating;
@override final  double? latitude;
@override final  double? longitude;
// Pour affichage prochain prise
@override final  int? nextScheduledAt;

/// Create a copy of DoseEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoseEventCopyWith<_DoseEvent> get copyWith => __$DoseEventCopyWithImpl<_DoseEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoseEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoseEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.prescriptionId, prescriptionId) || other.prescriptionId == prescriptionId)&&(identical(other.medicationName, medicationName) || other.medicationName == medicationName)&&(identical(other.medicationDci, medicationDci) || other.medicationDci == medicationDci)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note)&&(identical(other.effectRating, effectRating) || other.effectRating == effectRating)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.nextScheduledAt, nextScheduledAt) || other.nextScheduledAt == nextScheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,prescriptionId,medicationName,medicationDci,dosage,scheduledAt,status,takenAt,source,note,effectRating,latitude,longitude,nextScheduledAt);

@override
String toString() {
  return 'DoseEvent(id: $id, prescriptionId: $prescriptionId, medicationName: $medicationName, medicationDci: $medicationDci, dosage: $dosage, scheduledAt: $scheduledAt, status: $status, takenAt: $takenAt, source: $source, note: $note, effectRating: $effectRating, latitude: $latitude, longitude: $longitude, nextScheduledAt: $nextScheduledAt)';
}


}

/// @nodoc
abstract mixin class _$DoseEventCopyWith<$Res> implements $DoseEventCopyWith<$Res> {
  factory _$DoseEventCopyWith(_DoseEvent value, $Res Function(_DoseEvent) _then) = __$DoseEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String prescriptionId, String medicationName, String? medicationDci, String dosage, int scheduledAt, DoseStatus status, int? takenAt, DoseSource? source, String? note, int? effectRating, double? latitude, double? longitude, int? nextScheduledAt
});




}
/// @nodoc
class __$DoseEventCopyWithImpl<$Res>
    implements _$DoseEventCopyWith<$Res> {
  __$DoseEventCopyWithImpl(this._self, this._then);

  final _DoseEvent _self;
  final $Res Function(_DoseEvent) _then;

/// Create a copy of DoseEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prescriptionId = null,Object? medicationName = null,Object? medicationDci = freezed,Object? dosage = null,Object? scheduledAt = null,Object? status = null,Object? takenAt = freezed,Object? source = freezed,Object? note = freezed,Object? effectRating = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? nextScheduledAt = freezed,}) {
  return _then(_DoseEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prescriptionId: null == prescriptionId ? _self.prescriptionId : prescriptionId // ignore: cast_nullable_to_non_nullable
as String,medicationName: null == medicationName ? _self.medicationName : medicationName // ignore: cast_nullable_to_non_nullable
as String,medicationDci: freezed == medicationDci ? _self.medicationDci : medicationDci // ignore: cast_nullable_to_non_nullable
as String?,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DoseStatus,takenAt: freezed == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DoseSource?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,effectRating: freezed == effectRating ? _self.effectRating : effectRating // ignore: cast_nullable_to_non_nullable
as int?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,nextScheduledAt: freezed == nextScheduledAt ? _self.nextScheduledAt : nextScheduledAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
