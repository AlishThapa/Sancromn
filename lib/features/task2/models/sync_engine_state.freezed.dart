// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_engine_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncEngineState {

 SynchronizedEventEnvelope? get lastEvent; List<SynchronizedEventEnvelope> get history; int get serverTime; double get offset; double get rtt;
/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncEngineStateCopyWith<SyncEngineState> get copyWith => _$SyncEngineStateCopyWithImpl<SyncEngineState>(this as SyncEngineState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncEngineState&&(identical(other.lastEvent, lastEvent) || other.lastEvent == lastEvent)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.rtt, rtt) || other.rtt == rtt));
}


@override
int get hashCode => Object.hash(runtimeType,lastEvent,const DeepCollectionEquality().hash(history),serverTime,offset,rtt);

@override
String toString() {
  return 'SyncEngineState(lastEvent: $lastEvent, history: $history, serverTime: $serverTime, offset: $offset, rtt: $rtt)';
}


}

/// @nodoc
abstract mixin class $SyncEngineStateCopyWith<$Res>  {
  factory $SyncEngineStateCopyWith(SyncEngineState value, $Res Function(SyncEngineState) _then) = _$SyncEngineStateCopyWithImpl;
@useResult
$Res call({
 SynchronizedEventEnvelope? lastEvent, List<SynchronizedEventEnvelope> history, int serverTime, double offset, double rtt
});


$SynchronizedEventEnvelopeCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class _$SyncEngineStateCopyWithImpl<$Res>
    implements $SyncEngineStateCopyWith<$Res> {
  _$SyncEngineStateCopyWithImpl(this._self, this._then);

  final SyncEngineState _self;
  final $Res Function(SyncEngineState) _then;

/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastEvent = freezed,Object? history = null,Object? serverTime = null,Object? offset = null,Object? rtt = null,}) {
  return _then(_self.copyWith(
lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as SynchronizedEventEnvelope?,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<SynchronizedEventEnvelope>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as double,rtt: null == rtt ? _self.rtt : rtt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SynchronizedEventEnvelopeCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $SynchronizedEventEnvelopeCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [SyncEngineState].
extension SyncEngineStatePatterns on SyncEngineState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncEngineState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncEngineState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncEngineState value)  $default,){
final _that = this;
switch (_that) {
case _SyncEngineState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncEngineState value)?  $default,){
final _that = this;
switch (_that) {
case _SyncEngineState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SynchronizedEventEnvelope? lastEvent,  List<SynchronizedEventEnvelope> history,  int serverTime,  double offset,  double rtt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncEngineState() when $default != null:
return $default(_that.lastEvent,_that.history,_that.serverTime,_that.offset,_that.rtt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SynchronizedEventEnvelope? lastEvent,  List<SynchronizedEventEnvelope> history,  int serverTime,  double offset,  double rtt)  $default,) {final _that = this;
switch (_that) {
case _SyncEngineState():
return $default(_that.lastEvent,_that.history,_that.serverTime,_that.offset,_that.rtt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SynchronizedEventEnvelope? lastEvent,  List<SynchronizedEventEnvelope> history,  int serverTime,  double offset,  double rtt)?  $default,) {final _that = this;
switch (_that) {
case _SyncEngineState() when $default != null:
return $default(_that.lastEvent,_that.history,_that.serverTime,_that.offset,_that.rtt);case _:
  return null;

}
}

}

/// @nodoc


class _SyncEngineState implements SyncEngineState {
  const _SyncEngineState({this.lastEvent, final  List<SynchronizedEventEnvelope> history = const [], this.serverTime = 0, this.offset = 0, this.rtt = 0}): _history = history;
  

@override final  SynchronizedEventEnvelope? lastEvent;
 final  List<SynchronizedEventEnvelope> _history;
@override@JsonKey() List<SynchronizedEventEnvelope> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey() final  int serverTime;
@override@JsonKey() final  double offset;
@override@JsonKey() final  double rtt;

/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncEngineStateCopyWith<_SyncEngineState> get copyWith => __$SyncEngineStateCopyWithImpl<_SyncEngineState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncEngineState&&(identical(other.lastEvent, lastEvent) || other.lastEvent == lastEvent)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.rtt, rtt) || other.rtt == rtt));
}


@override
int get hashCode => Object.hash(runtimeType,lastEvent,const DeepCollectionEquality().hash(_history),serverTime,offset,rtt);

@override
String toString() {
  return 'SyncEngineState(lastEvent: $lastEvent, history: $history, serverTime: $serverTime, offset: $offset, rtt: $rtt)';
}


}

/// @nodoc
abstract mixin class _$SyncEngineStateCopyWith<$Res> implements $SyncEngineStateCopyWith<$Res> {
  factory _$SyncEngineStateCopyWith(_SyncEngineState value, $Res Function(_SyncEngineState) _then) = __$SyncEngineStateCopyWithImpl;
@override @useResult
$Res call({
 SynchronizedEventEnvelope? lastEvent, List<SynchronizedEventEnvelope> history, int serverTime, double offset, double rtt
});


@override $SynchronizedEventEnvelopeCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class __$SyncEngineStateCopyWithImpl<$Res>
    implements _$SyncEngineStateCopyWith<$Res> {
  __$SyncEngineStateCopyWithImpl(this._self, this._then);

  final _SyncEngineState _self;
  final $Res Function(_SyncEngineState) _then;

/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastEvent = freezed,Object? history = null,Object? serverTime = null,Object? offset = null,Object? rtt = null,}) {
  return _then(_SyncEngineState(
lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as SynchronizedEventEnvelope?,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<SynchronizedEventEnvelope>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as double,rtt: null == rtt ? _self.rtt : rtt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of SyncEngineState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SynchronizedEventEnvelopeCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $SynchronizedEventEnvelopeCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}

// dart format on
