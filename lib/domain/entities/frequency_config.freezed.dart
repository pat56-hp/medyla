// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'frequency_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimeWindow {

@TimeOfDayConverter() TimeOfDay get start;@TimeOfDayConverter() TimeOfDay get end;
/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<TimeWindow> get copyWith => _$TimeWindowCopyWithImpl<TimeWindow>(this as TimeWindow, _$identity);

  /// Serializes this TimeWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeWindow&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'TimeWindow(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $TimeWindowCopyWith<$Res>  {
  factory $TimeWindowCopyWith(TimeWindow value, $Res Function(TimeWindow) _then) = _$TimeWindowCopyWithImpl;
@useResult
$Res call({
@TimeOfDayConverter() TimeOfDay start,@TimeOfDayConverter() TimeOfDay end
});




}
/// @nodoc
class _$TimeWindowCopyWithImpl<$Res>
    implements $TimeWindowCopyWith<$Res> {
  _$TimeWindowCopyWithImpl(this._self, this._then);

  final TimeWindow _self;
  final $Res Function(TimeWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(_self.copyWith(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as TimeOfDay,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as TimeOfDay,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeWindow].
extension TimeWindowPatterns on TimeWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeWindow value)  $default,){
final _that = this;
switch (_that) {
case _TimeWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeWindow value)?  $default,){
final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@TimeOfDayConverter()  TimeOfDay start, @TimeOfDayConverter()  TimeOfDay end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@TimeOfDayConverter()  TimeOfDay start, @TimeOfDayConverter()  TimeOfDay end)  $default,) {final _that = this;
switch (_that) {
case _TimeWindow():
return $default(_that.start,_that.end);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@TimeOfDayConverter()  TimeOfDay start, @TimeOfDayConverter()  TimeOfDay end)?  $default,) {final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
return $default(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeWindow implements TimeWindow {
  const _TimeWindow({@TimeOfDayConverter() required this.start, @TimeOfDayConverter() required this.end});
  factory _TimeWindow.fromJson(Map<String, dynamic> json) => _$TimeWindowFromJson(json);

@override@TimeOfDayConverter() final  TimeOfDay start;
@override@TimeOfDayConverter() final  TimeOfDay end;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeWindowCopyWith<_TimeWindow> get copyWith => __$TimeWindowCopyWithImpl<_TimeWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeWindowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeWindow&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'TimeWindow(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$TimeWindowCopyWith<$Res> implements $TimeWindowCopyWith<$Res> {
  factory _$TimeWindowCopyWith(_TimeWindow value, $Res Function(_TimeWindow) _then) = __$TimeWindowCopyWithImpl;
@override @useResult
$Res call({
@TimeOfDayConverter() TimeOfDay start,@TimeOfDayConverter() TimeOfDay end
});




}
/// @nodoc
class __$TimeWindowCopyWithImpl<$Res>
    implements _$TimeWindowCopyWith<$Res> {
  __$TimeWindowCopyWithImpl(this._self, this._then);

  final _TimeWindow _self;
  final $Res Function(_TimeWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_TimeWindow(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as TimeOfDay,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as TimeOfDay,
  ));
}


}

FrequencyConfig _$FrequencyConfigFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'fixedHours':
          return FixedHours.fromJson(
            json
          );
                case 'interval':
          return Interval.fromJson(
            json
          );
                case 'windows':
          return Windows.fromJson(
            json
          );
                case 'specificDays':
          return SpecificDays.fromJson(
            json
          );
                case 'cycle':
          return Cycle.fromJson(
            json
          );
                case 'prn':
          return Prn.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'FrequencyConfig',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$FrequencyConfig {



  /// Serializes this FrequencyConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrequencyConfig);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FrequencyConfig()';
}


}

/// @nodoc
class $FrequencyConfigCopyWith<$Res>  {
$FrequencyConfigCopyWith(FrequencyConfig _, $Res Function(FrequencyConfig) __);
}


/// Adds pattern-matching-related methods to [FrequencyConfig].
extension FrequencyConfigPatterns on FrequencyConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FixedHours value)?  fixedHours,TResult Function( Interval value)?  interval,TResult Function( Windows value)?  windows,TResult Function( SpecificDays value)?  specificDays,TResult Function( Cycle value)?  cycle,TResult Function( Prn value)?  prn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FixedHours() when fixedHours != null:
return fixedHours(_that);case Interval() when interval != null:
return interval(_that);case Windows() when windows != null:
return windows(_that);case SpecificDays() when specificDays != null:
return specificDays(_that);case Cycle() when cycle != null:
return cycle(_that);case Prn() when prn != null:
return prn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FixedHours value)  fixedHours,required TResult Function( Interval value)  interval,required TResult Function( Windows value)  windows,required TResult Function( SpecificDays value)  specificDays,required TResult Function( Cycle value)  cycle,required TResult Function( Prn value)  prn,}){
final _that = this;
switch (_that) {
case FixedHours():
return fixedHours(_that);case Interval():
return interval(_that);case Windows():
return windows(_that);case SpecificDays():
return specificDays(_that);case Cycle():
return cycle(_that);case Prn():
return prn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FixedHours value)?  fixedHours,TResult? Function( Interval value)?  interval,TResult? Function( Windows value)?  windows,TResult? Function( SpecificDays value)?  specificDays,TResult? Function( Cycle value)?  cycle,TResult? Function( Prn value)?  prn,}){
final _that = this;
switch (_that) {
case FixedHours() when fixedHours != null:
return fixedHours(_that);case Interval() when interval != null:
return interval(_that);case Windows() when windows != null:
return windows(_that);case SpecificDays() when specificDays != null:
return specificDays(_that);case Cycle() when cycle != null:
return cycle(_that);case Prn() when prn != null:
return prn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@TimeOfDayConverter()  List<TimeOfDay> times)?  fixedHours,TResult Function( int intervalHours)?  interval,TResult Function( List<TimeWindow> windows)?  windows,TResult Function( List<int> days)?  specificDays,TResult Function( int onDays,  int offDays)?  cycle,TResult Function( int maxPerDay,  int minIntervalHours)?  prn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FixedHours() when fixedHours != null:
return fixedHours(_that.times);case Interval() when interval != null:
return interval(_that.intervalHours);case Windows() when windows != null:
return windows(_that.windows);case SpecificDays() when specificDays != null:
return specificDays(_that.days);case Cycle() when cycle != null:
return cycle(_that.onDays,_that.offDays);case Prn() when prn != null:
return prn(_that.maxPerDay,_that.minIntervalHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@TimeOfDayConverter()  List<TimeOfDay> times)  fixedHours,required TResult Function( int intervalHours)  interval,required TResult Function( List<TimeWindow> windows)  windows,required TResult Function( List<int> days)  specificDays,required TResult Function( int onDays,  int offDays)  cycle,required TResult Function( int maxPerDay,  int minIntervalHours)  prn,}) {final _that = this;
switch (_that) {
case FixedHours():
return fixedHours(_that.times);case Interval():
return interval(_that.intervalHours);case Windows():
return windows(_that.windows);case SpecificDays():
return specificDays(_that.days);case Cycle():
return cycle(_that.onDays,_that.offDays);case Prn():
return prn(_that.maxPerDay,_that.minIntervalHours);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@TimeOfDayConverter()  List<TimeOfDay> times)?  fixedHours,TResult? Function( int intervalHours)?  interval,TResult? Function( List<TimeWindow> windows)?  windows,TResult? Function( List<int> days)?  specificDays,TResult? Function( int onDays,  int offDays)?  cycle,TResult? Function( int maxPerDay,  int minIntervalHours)?  prn,}) {final _that = this;
switch (_that) {
case FixedHours() when fixedHours != null:
return fixedHours(_that.times);case Interval() when interval != null:
return interval(_that.intervalHours);case Windows() when windows != null:
return windows(_that.windows);case SpecificDays() when specificDays != null:
return specificDays(_that.days);case Cycle() when cycle != null:
return cycle(_that.onDays,_that.offDays);case Prn() when prn != null:
return prn(_that.maxPerDay,_that.minIntervalHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class FixedHours implements FrequencyConfig {
  const FixedHours({@TimeOfDayConverter() required final  List<TimeOfDay> times, final  String? $type}): _times = times,$type = $type ?? 'fixedHours';
  factory FixedHours.fromJson(Map<String, dynamic> json) => _$FixedHoursFromJson(json);

 final  List<TimeOfDay> _times;
@TimeOfDayConverter() List<TimeOfDay> get times {
  if (_times is EqualUnmodifiableListView) return _times;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_times);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FixedHoursCopyWith<FixedHours> get copyWith => _$FixedHoursCopyWithImpl<FixedHours>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FixedHoursToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FixedHours&&const DeepCollectionEquality().equals(other._times, _times));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_times));

@override
String toString() {
  return 'FrequencyConfig.fixedHours(times: $times)';
}


}

/// @nodoc
abstract mixin class $FixedHoursCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $FixedHoursCopyWith(FixedHours value, $Res Function(FixedHours) _then) = _$FixedHoursCopyWithImpl;
@useResult
$Res call({
@TimeOfDayConverter() List<TimeOfDay> times
});




}
/// @nodoc
class _$FixedHoursCopyWithImpl<$Res>
    implements $FixedHoursCopyWith<$Res> {
  _$FixedHoursCopyWithImpl(this._self, this._then);

  final FixedHours _self;
  final $Res Function(FixedHours) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? times = null,}) {
  return _then(FixedHours(
times: null == times ? _self._times : times // ignore: cast_nullable_to_non_nullable
as List<TimeOfDay>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Interval implements FrequencyConfig {
  const Interval({required this.intervalHours, final  String? $type}): $type = $type ?? 'interval';
  factory Interval.fromJson(Map<String, dynamic> json) => _$IntervalFromJson(json);

 final  int intervalHours;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervalCopyWith<Interval> get copyWith => _$IntervalCopyWithImpl<Interval>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Interval&&(identical(other.intervalHours, intervalHours) || other.intervalHours == intervalHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,intervalHours);

@override
String toString() {
  return 'FrequencyConfig.interval(intervalHours: $intervalHours)';
}


}

/// @nodoc
abstract mixin class $IntervalCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $IntervalCopyWith(Interval value, $Res Function(Interval) _then) = _$IntervalCopyWithImpl;
@useResult
$Res call({
 int intervalHours
});




}
/// @nodoc
class _$IntervalCopyWithImpl<$Res>
    implements $IntervalCopyWith<$Res> {
  _$IntervalCopyWithImpl(this._self, this._then);

  final Interval _self;
  final $Res Function(Interval) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? intervalHours = null,}) {
  return _then(Interval(
intervalHours: null == intervalHours ? _self.intervalHours : intervalHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Windows implements FrequencyConfig {
  const Windows({required final  List<TimeWindow> windows, final  String? $type}): _windows = windows,$type = $type ?? 'windows';
  factory Windows.fromJson(Map<String, dynamic> json) => _$WindowsFromJson(json);

 final  List<TimeWindow> _windows;
 List<TimeWindow> get windows {
  if (_windows is EqualUnmodifiableListView) return _windows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windows);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WindowsCopyWith<Windows> get copyWith => _$WindowsCopyWithImpl<Windows>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WindowsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Windows&&const DeepCollectionEquality().equals(other._windows, _windows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_windows));

@override
String toString() {
  return 'FrequencyConfig.windows(windows: $windows)';
}


}

/// @nodoc
abstract mixin class $WindowsCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $WindowsCopyWith(Windows value, $Res Function(Windows) _then) = _$WindowsCopyWithImpl;
@useResult
$Res call({
 List<TimeWindow> windows
});




}
/// @nodoc
class _$WindowsCopyWithImpl<$Res>
    implements $WindowsCopyWith<$Res> {
  _$WindowsCopyWithImpl(this._self, this._then);

  final Windows _self;
  final $Res Function(Windows) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? windows = null,}) {
  return _then(Windows(
windows: null == windows ? _self._windows : windows // ignore: cast_nullable_to_non_nullable
as List<TimeWindow>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SpecificDays implements FrequencyConfig {
  const SpecificDays({required final  List<int> days, final  String? $type}): _days = days,$type = $type ?? 'specificDays';
  factory SpecificDays.fromJson(Map<String, dynamic> json) => _$SpecificDaysFromJson(json);

 final  List<int> _days;
 List<int> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpecificDaysCopyWith<SpecificDays> get copyWith => _$SpecificDaysCopyWithImpl<SpecificDays>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpecificDaysToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpecificDays&&const DeepCollectionEquality().equals(other._days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'FrequencyConfig.specificDays(days: $days)';
}


}

/// @nodoc
abstract mixin class $SpecificDaysCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $SpecificDaysCopyWith(SpecificDays value, $Res Function(SpecificDays) _then) = _$SpecificDaysCopyWithImpl;
@useResult
$Res call({
 List<int> days
});




}
/// @nodoc
class _$SpecificDaysCopyWithImpl<$Res>
    implements $SpecificDaysCopyWith<$Res> {
  _$SpecificDaysCopyWithImpl(this._self, this._then);

  final SpecificDays _self;
  final $Res Function(SpecificDays) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(SpecificDays(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Cycle implements FrequencyConfig {
  const Cycle({required this.onDays, required this.offDays, final  String? $type}): $type = $type ?? 'cycle';
  factory Cycle.fromJson(Map<String, dynamic> json) => _$CycleFromJson(json);

 final  int onDays;
 final  int offDays;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CycleCopyWith<Cycle> get copyWith => _$CycleCopyWithImpl<Cycle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CycleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cycle&&(identical(other.onDays, onDays) || other.onDays == onDays)&&(identical(other.offDays, offDays) || other.offDays == offDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,onDays,offDays);

@override
String toString() {
  return 'FrequencyConfig.cycle(onDays: $onDays, offDays: $offDays)';
}


}

/// @nodoc
abstract mixin class $CycleCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $CycleCopyWith(Cycle value, $Res Function(Cycle) _then) = _$CycleCopyWithImpl;
@useResult
$Res call({
 int onDays, int offDays
});




}
/// @nodoc
class _$CycleCopyWithImpl<$Res>
    implements $CycleCopyWith<$Res> {
  _$CycleCopyWithImpl(this._self, this._then);

  final Cycle _self;
  final $Res Function(Cycle) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onDays = null,Object? offDays = null,}) {
  return _then(Cycle(
onDays: null == onDays ? _self.onDays : onDays // ignore: cast_nullable_to_non_nullable
as int,offDays: null == offDays ? _self.offDays : offDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Prn implements FrequencyConfig {
  const Prn({required this.maxPerDay, required this.minIntervalHours, final  String? $type}): $type = $type ?? 'prn';
  factory Prn.fromJson(Map<String, dynamic> json) => _$PrnFromJson(json);

 final  int maxPerDay;
 final  int minIntervalHours;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrnCopyWith<Prn> get copyWith => _$PrnCopyWithImpl<Prn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrnToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Prn&&(identical(other.maxPerDay, maxPerDay) || other.maxPerDay == maxPerDay)&&(identical(other.minIntervalHours, minIntervalHours) || other.minIntervalHours == minIntervalHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,maxPerDay,minIntervalHours);

@override
String toString() {
  return 'FrequencyConfig.prn(maxPerDay: $maxPerDay, minIntervalHours: $minIntervalHours)';
}


}

/// @nodoc
abstract mixin class $PrnCopyWith<$Res> implements $FrequencyConfigCopyWith<$Res> {
  factory $PrnCopyWith(Prn value, $Res Function(Prn) _then) = _$PrnCopyWithImpl;
@useResult
$Res call({
 int maxPerDay, int minIntervalHours
});




}
/// @nodoc
class _$PrnCopyWithImpl<$Res>
    implements $PrnCopyWith<$Res> {
  _$PrnCopyWithImpl(this._self, this._then);

  final Prn _self;
  final $Res Function(Prn) _then;

/// Create a copy of FrequencyConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxPerDay = null,Object? minIntervalHours = null,}) {
  return _then(Prn(
maxPerDay: null == maxPerDay ? _self.maxPerDay : maxPerDay // ignore: cast_nullable_to_non_nullable
as int,minIntervalHours: null == minIntervalHours ? _self.minIntervalHours : minIntervalHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
