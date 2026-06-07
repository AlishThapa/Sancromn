// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'synchronized_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SynchronizedEventEnvelope {

 String get id; Map<String, dynamic> get payload; int get effectiveAt;// Server-side execution target (ms)
 int get expiresAt;
/// Create a copy of SynchronizedEventEnvelope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SynchronizedEventEnvelopeCopyWith<SynchronizedEventEnvelope> get copyWith => _$SynchronizedEventEnvelopeCopyWithImpl<SynchronizedEventEnvelope>(this as SynchronizedEventEnvelope, _$identity);

  /// Serializes this SynchronizedEventEnvelope to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SynchronizedEventEnvelope&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.payload, payload)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(payload),effectiveAt,expiresAt);

@override
String toString() {
  return 'SynchronizedEventEnvelope(id: $id, payload: $payload, effectiveAt: $effectiveAt, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $SynchronizedEventEnvelopeCopyWith<$Res>  {
  factory $SynchronizedEventEnvelopeCopyWith(SynchronizedEventEnvelope value, $Res Function(SynchronizedEventEnvelope) _then) = _$SynchronizedEventEnvelopeCopyWithImpl;
@useResult
$Res call({
 String id, Map<String, dynamic> payload, int effectiveAt, int expiresAt
});




}
/// @nodoc
class _$SynchronizedEventEnvelopeCopyWithImpl<$Res>
    implements $SynchronizedEventEnvelopeCopyWith<$Res> {
  _$SynchronizedEventEnvelopeCopyWithImpl(this._self, this._then);

  final SynchronizedEventEnvelope _self;
  final $Res Function(SynchronizedEventEnvelope) _then;

/// Create a copy of SynchronizedEventEnvelope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? payload = null,Object? effectiveAt = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SynchronizedEventEnvelope].
extension SynchronizedEventEnvelopePatterns on SynchronizedEventEnvelope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SynchronizedEventEnvelope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SynchronizedEventEnvelope value)  $default,){
final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SynchronizedEventEnvelope value)?  $default,){
final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Map<String, dynamic> payload,  int effectiveAt,  int expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope() when $default != null:
return $default(_that.id,_that.payload,_that.effectiveAt,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Map<String, dynamic> payload,  int effectiveAt,  int expiresAt)  $default,) {final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope():
return $default(_that.id,_that.payload,_that.effectiveAt,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Map<String, dynamic> payload,  int effectiveAt,  int expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _SynchronizedEventEnvelope() when $default != null:
return $default(_that.id,_that.payload,_that.effectiveAt,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SynchronizedEventEnvelope extends SynchronizedEventEnvelope {
  const _SynchronizedEventEnvelope({required this.id, required final  Map<String, dynamic> payload, required this.effectiveAt, required this.expiresAt}): _payload = payload,super._();
  factory _SynchronizedEventEnvelope.fromJson(Map<String, dynamic> json) => _$SynchronizedEventEnvelopeFromJson(json);

@override final  String id;
 final  Map<String, dynamic> _payload;
@override Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override final  int effectiveAt;
// Server-side execution target (ms)
@override final  int expiresAt;

/// Create a copy of SynchronizedEventEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SynchronizedEventEnvelopeCopyWith<_SynchronizedEventEnvelope> get copyWith => __$SynchronizedEventEnvelopeCopyWithImpl<_SynchronizedEventEnvelope>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SynchronizedEventEnvelopeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SynchronizedEventEnvelope&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._payload, _payload)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_payload),effectiveAt,expiresAt);

@override
String toString() {
  return 'SynchronizedEventEnvelope(id: $id, payload: $payload, effectiveAt: $effectiveAt, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$SynchronizedEventEnvelopeCopyWith<$Res> implements $SynchronizedEventEnvelopeCopyWith<$Res> {
  factory _$SynchronizedEventEnvelopeCopyWith(_SynchronizedEventEnvelope value, $Res Function(_SynchronizedEventEnvelope) _then) = __$SynchronizedEventEnvelopeCopyWithImpl;
@override @useResult
$Res call({
 String id, Map<String, dynamic> payload, int effectiveAt, int expiresAt
});




}
/// @nodoc
class __$SynchronizedEventEnvelopeCopyWithImpl<$Res>
    implements _$SynchronizedEventEnvelopeCopyWith<$Res> {
  __$SynchronizedEventEnvelopeCopyWithImpl(this._self, this._then);

  final _SynchronizedEventEnvelope _self;
  final $Res Function(_SynchronizedEventEnvelope) _then;

/// Create a copy of SynchronizedEventEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? payload = null,Object? effectiveAt = null,Object? expiresAt = null,}) {
  return _then(_SynchronizedEventEnvelope(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
