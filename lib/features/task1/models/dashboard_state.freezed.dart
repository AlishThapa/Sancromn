// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardMetric {

 String get id; double get value; int get timestamp;
/// Create a copy of DashboardMetric
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardMetricCopyWith<DashboardMetric> get copyWith => _$DashboardMetricCopyWithImpl<DashboardMetric>(this as DashboardMetric, _$identity);

  /// Serializes this DashboardMetric to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardMetric&&(identical(other.id, id) || other.id == id)&&(identical(other.value, value) || other.value == value)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,value,timestamp);

@override
String toString() {
  return 'DashboardMetric(id: $id, value: $value, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $DashboardMetricCopyWith<$Res>  {
  factory $DashboardMetricCopyWith(DashboardMetric value, $Res Function(DashboardMetric) _then) = _$DashboardMetricCopyWithImpl;
@useResult
$Res call({
 String id, double value, int timestamp
});




}
/// @nodoc
class _$DashboardMetricCopyWithImpl<$Res>
    implements $DashboardMetricCopyWith<$Res> {
  _$DashboardMetricCopyWithImpl(this._self, this._then);

  final DashboardMetric _self;
  final $Res Function(DashboardMetric) _then;

/// Create a copy of DashboardMetric
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? value = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardMetric].
extension DashboardMetricPatterns on DashboardMetric {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardMetric value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardMetric() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardMetric value)  $default,){
final _that = this;
switch (_that) {
case _DashboardMetric():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardMetric value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardMetric() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double value,  int timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardMetric() when $default != null:
return $default(_that.id,_that.value,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double value,  int timestamp)  $default,) {final _that = this;
switch (_that) {
case _DashboardMetric():
return $default(_that.id,_that.value,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double value,  int timestamp)?  $default,) {final _that = this;
switch (_that) {
case _DashboardMetric() when $default != null:
return $default(_that.id,_that.value,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardMetric implements DashboardMetric {
  const _DashboardMetric({required this.id, required this.value, required this.timestamp});
  factory _DashboardMetric.fromJson(Map<String, dynamic> json) => _$DashboardMetricFromJson(json);

@override final  String id;
@override final  double value;
@override final  int timestamp;

/// Create a copy of DashboardMetric
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardMetricCopyWith<_DashboardMetric> get copyWith => __$DashboardMetricCopyWithImpl<_DashboardMetric>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardMetricToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardMetric&&(identical(other.id, id) || other.id == id)&&(identical(other.value, value) || other.value == value)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,value,timestamp);

@override
String toString() {
  return 'DashboardMetric(id: $id, value: $value, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$DashboardMetricCopyWith<$Res> implements $DashboardMetricCopyWith<$Res> {
  factory _$DashboardMetricCopyWith(_DashboardMetric value, $Res Function(_DashboardMetric) _then) = __$DashboardMetricCopyWithImpl;
@override @useResult
$Res call({
 String id, double value, int timestamp
});




}
/// @nodoc
class __$DashboardMetricCopyWithImpl<$Res>
    implements _$DashboardMetricCopyWith<$Res> {
  __$DashboardMetricCopyWithImpl(this._self, this._then);

  final _DashboardMetric _self;
  final $Res Function(_DashboardMetric) _then;

/// Create a copy of DashboardMetric
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? value = null,Object? timestamp = null,}) {
  return _then(_DashboardMetric(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DashboardState {

 Map<String, DashboardMetric> get metrics; int get lastUpdateTimestamp; bool get isSimulationRunning;
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);

  /// Serializes this DashboardState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&const DeepCollectionEquality().equals(other.metrics, metrics)&&(identical(other.lastUpdateTimestamp, lastUpdateTimestamp) || other.lastUpdateTimestamp == lastUpdateTimestamp)&&(identical(other.isSimulationRunning, isSimulationRunning) || other.isSimulationRunning == isSimulationRunning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(metrics),lastUpdateTimestamp,isSimulationRunning);

@override
String toString() {
  return 'DashboardState(metrics: $metrics, lastUpdateTimestamp: $lastUpdateTimestamp, isSimulationRunning: $isSimulationRunning)';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 Map<String, DashboardMetric> metrics, int lastUpdateTimestamp, bool isSimulationRunning
});




}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? metrics = null,Object? lastUpdateTimestamp = null,Object? isSimulationRunning = null,}) {
  return _then(_self.copyWith(
metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as Map<String, DashboardMetric>,lastUpdateTimestamp: null == lastUpdateTimestamp ? _self.lastUpdateTimestamp : lastUpdateTimestamp // ignore: cast_nullable_to_non_nullable
as int,isSimulationRunning: null == isSimulationRunning ? _self.isSimulationRunning : isSimulationRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardState value)  $default,){
final _that = this;
switch (_that) {
case _DashboardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardState value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, DashboardMetric> metrics,  int lastUpdateTimestamp,  bool isSimulationRunning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.metrics,_that.lastUpdateTimestamp,_that.isSimulationRunning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, DashboardMetric> metrics,  int lastUpdateTimestamp,  bool isSimulationRunning)  $default,) {final _that = this;
switch (_that) {
case _DashboardState():
return $default(_that.metrics,_that.lastUpdateTimestamp,_that.isSimulationRunning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, DashboardMetric> metrics,  int lastUpdateTimestamp,  bool isSimulationRunning)?  $default,) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.metrics,_that.lastUpdateTimestamp,_that.isSimulationRunning);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardState implements DashboardState {
  const _DashboardState({final  Map<String, DashboardMetric> metrics = const {}, this.lastUpdateTimestamp = 0, this.isSimulationRunning = true}): _metrics = metrics;
  factory _DashboardState.fromJson(Map<String, dynamic> json) => _$DashboardStateFromJson(json);

 final  Map<String, DashboardMetric> _metrics;
@override@JsonKey() Map<String, DashboardMetric> get metrics {
  if (_metrics is EqualUnmodifiableMapView) return _metrics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metrics);
}

@override@JsonKey() final  int lastUpdateTimestamp;
@override@JsonKey() final  bool isSimulationRunning;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStateCopyWith<_DashboardState> get copyWith => __$DashboardStateCopyWithImpl<_DashboardState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardState&&const DeepCollectionEquality().equals(other._metrics, _metrics)&&(identical(other.lastUpdateTimestamp, lastUpdateTimestamp) || other.lastUpdateTimestamp == lastUpdateTimestamp)&&(identical(other.isSimulationRunning, isSimulationRunning) || other.isSimulationRunning == isSimulationRunning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_metrics),lastUpdateTimestamp,isSimulationRunning);

@override
String toString() {
  return 'DashboardState(metrics: $metrics, lastUpdateTimestamp: $lastUpdateTimestamp, isSimulationRunning: $isSimulationRunning)';
}


}

/// @nodoc
abstract mixin class _$DashboardStateCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory _$DashboardStateCopyWith(_DashboardState value, $Res Function(_DashboardState) _then) = __$DashboardStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, DashboardMetric> metrics, int lastUpdateTimestamp, bool isSimulationRunning
});




}
/// @nodoc
class __$DashboardStateCopyWithImpl<$Res>
    implements _$DashboardStateCopyWith<$Res> {
  __$DashboardStateCopyWithImpl(this._self, this._then);

  final _DashboardState _self;
  final $Res Function(_DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? metrics = null,Object? lastUpdateTimestamp = null,Object? isSimulationRunning = null,}) {
  return _then(_DashboardState(
metrics: null == metrics ? _self._metrics : metrics // ignore: cast_nullable_to_non_nullable
as Map<String, DashboardMetric>,lastUpdateTimestamp: null == lastUpdateTimestamp ? _self.lastUpdateTimestamp : lastUpdateTimestamp // ignore: cast_nullable_to_non_nullable
as int,isSimulationRunning: null == isSimulationRunning ? _self.isSimulationRunning : isSimulationRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
