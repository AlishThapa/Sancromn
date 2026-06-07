// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SecurityState {

 bool get isInitializing; bool get isCompromised; String? get failureReason; SecurityCheckStatus get sslPinningStatus; SecurityCheckStatus get hardwareKeysStatus; SecurityCheckStatus get requestSigningStatus; SecurityCheckStatus get platformAttestationStatus;
/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityStateCopyWith<SecurityState> get copyWith => _$SecurityStateCopyWithImpl<SecurityState>(this as SecurityState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityState&&(identical(other.isInitializing, isInitializing) || other.isInitializing == isInitializing)&&(identical(other.isCompromised, isCompromised) || other.isCompromised == isCompromised)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.sslPinningStatus, sslPinningStatus) || other.sslPinningStatus == sslPinningStatus)&&(identical(other.hardwareKeysStatus, hardwareKeysStatus) || other.hardwareKeysStatus == hardwareKeysStatus)&&(identical(other.requestSigningStatus, requestSigningStatus) || other.requestSigningStatus == requestSigningStatus)&&(identical(other.platformAttestationStatus, platformAttestationStatus) || other.platformAttestationStatus == platformAttestationStatus));
}


@override
int get hashCode => Object.hash(runtimeType,isInitializing,isCompromised,failureReason,sslPinningStatus,hardwareKeysStatus,requestSigningStatus,platformAttestationStatus);

@override
String toString() {
  return 'SecurityState(isInitializing: $isInitializing, isCompromised: $isCompromised, failureReason: $failureReason, sslPinningStatus: $sslPinningStatus, hardwareKeysStatus: $hardwareKeysStatus, requestSigningStatus: $requestSigningStatus, platformAttestationStatus: $platformAttestationStatus)';
}


}

/// @nodoc
abstract mixin class $SecurityStateCopyWith<$Res>  {
  factory $SecurityStateCopyWith(SecurityState value, $Res Function(SecurityState) _then) = _$SecurityStateCopyWithImpl;
@useResult
$Res call({
 bool isInitializing, bool isCompromised, String? failureReason, SecurityCheckStatus sslPinningStatus, SecurityCheckStatus hardwareKeysStatus, SecurityCheckStatus requestSigningStatus, SecurityCheckStatus platformAttestationStatus
});




}
/// @nodoc
class _$SecurityStateCopyWithImpl<$Res>
    implements $SecurityStateCopyWith<$Res> {
  _$SecurityStateCopyWithImpl(this._self, this._then);

  final SecurityState _self;
  final $Res Function(SecurityState) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isInitializing = null,Object? isCompromised = null,Object? failureReason = freezed,Object? sslPinningStatus = null,Object? hardwareKeysStatus = null,Object? requestSigningStatus = null,Object? platformAttestationStatus = null,}) {
  return _then(_self.copyWith(
isInitializing: null == isInitializing ? _self.isInitializing : isInitializing // ignore: cast_nullable_to_non_nullable
as bool,isCompromised: null == isCompromised ? _self.isCompromised : isCompromised // ignore: cast_nullable_to_non_nullable
as bool,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,sslPinningStatus: null == sslPinningStatus ? _self.sslPinningStatus : sslPinningStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,hardwareKeysStatus: null == hardwareKeysStatus ? _self.hardwareKeysStatus : hardwareKeysStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,requestSigningStatus: null == requestSigningStatus ? _self.requestSigningStatus : requestSigningStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,platformAttestationStatus: null == platformAttestationStatus ? _self.platformAttestationStatus : platformAttestationStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityState].
extension SecurityStatePatterns on SecurityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityState value)  $default,){
final _that = this;
switch (_that) {
case _SecurityState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityState value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isInitializing,  bool isCompromised,  String? failureReason,  SecurityCheckStatus sslPinningStatus,  SecurityCheckStatus hardwareKeysStatus,  SecurityCheckStatus requestSigningStatus,  SecurityCheckStatus platformAttestationStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
return $default(_that.isInitializing,_that.isCompromised,_that.failureReason,_that.sslPinningStatus,_that.hardwareKeysStatus,_that.requestSigningStatus,_that.platformAttestationStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isInitializing,  bool isCompromised,  String? failureReason,  SecurityCheckStatus sslPinningStatus,  SecurityCheckStatus hardwareKeysStatus,  SecurityCheckStatus requestSigningStatus,  SecurityCheckStatus platformAttestationStatus)  $default,) {final _that = this;
switch (_that) {
case _SecurityState():
return $default(_that.isInitializing,_that.isCompromised,_that.failureReason,_that.sslPinningStatus,_that.hardwareKeysStatus,_that.requestSigningStatus,_that.platformAttestationStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isInitializing,  bool isCompromised,  String? failureReason,  SecurityCheckStatus sslPinningStatus,  SecurityCheckStatus hardwareKeysStatus,  SecurityCheckStatus requestSigningStatus,  SecurityCheckStatus platformAttestationStatus)?  $default,) {final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
return $default(_that.isInitializing,_that.isCompromised,_that.failureReason,_that.sslPinningStatus,_that.hardwareKeysStatus,_that.requestSigningStatus,_that.platformAttestationStatus);case _:
  return null;

}
}

}

/// @nodoc


class _SecurityState implements SecurityState {
  const _SecurityState({this.isInitializing = false, this.isCompromised = false, this.failureReason, this.sslPinningStatus = SecurityCheckStatus.pending, this.hardwareKeysStatus = SecurityCheckStatus.pending, this.requestSigningStatus = SecurityCheckStatus.pending, this.platformAttestationStatus = SecurityCheckStatus.pending});
  

@override@JsonKey() final  bool isInitializing;
@override@JsonKey() final  bool isCompromised;
@override final  String? failureReason;
@override@JsonKey() final  SecurityCheckStatus sslPinningStatus;
@override@JsonKey() final  SecurityCheckStatus hardwareKeysStatus;
@override@JsonKey() final  SecurityCheckStatus requestSigningStatus;
@override@JsonKey() final  SecurityCheckStatus platformAttestationStatus;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityStateCopyWith<_SecurityState> get copyWith => __$SecurityStateCopyWithImpl<_SecurityState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityState&&(identical(other.isInitializing, isInitializing) || other.isInitializing == isInitializing)&&(identical(other.isCompromised, isCompromised) || other.isCompromised == isCompromised)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.sslPinningStatus, sslPinningStatus) || other.sslPinningStatus == sslPinningStatus)&&(identical(other.hardwareKeysStatus, hardwareKeysStatus) || other.hardwareKeysStatus == hardwareKeysStatus)&&(identical(other.requestSigningStatus, requestSigningStatus) || other.requestSigningStatus == requestSigningStatus)&&(identical(other.platformAttestationStatus, platformAttestationStatus) || other.platformAttestationStatus == platformAttestationStatus));
}


@override
int get hashCode => Object.hash(runtimeType,isInitializing,isCompromised,failureReason,sslPinningStatus,hardwareKeysStatus,requestSigningStatus,platformAttestationStatus);

@override
String toString() {
  return 'SecurityState(isInitializing: $isInitializing, isCompromised: $isCompromised, failureReason: $failureReason, sslPinningStatus: $sslPinningStatus, hardwareKeysStatus: $hardwareKeysStatus, requestSigningStatus: $requestSigningStatus, platformAttestationStatus: $platformAttestationStatus)';
}


}

/// @nodoc
abstract mixin class _$SecurityStateCopyWith<$Res> implements $SecurityStateCopyWith<$Res> {
  factory _$SecurityStateCopyWith(_SecurityState value, $Res Function(_SecurityState) _then) = __$SecurityStateCopyWithImpl;
@override @useResult
$Res call({
 bool isInitializing, bool isCompromised, String? failureReason, SecurityCheckStatus sslPinningStatus, SecurityCheckStatus hardwareKeysStatus, SecurityCheckStatus requestSigningStatus, SecurityCheckStatus platformAttestationStatus
});




}
/// @nodoc
class __$SecurityStateCopyWithImpl<$Res>
    implements _$SecurityStateCopyWith<$Res> {
  __$SecurityStateCopyWithImpl(this._self, this._then);

  final _SecurityState _self;
  final $Res Function(_SecurityState) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isInitializing = null,Object? isCompromised = null,Object? failureReason = freezed,Object? sslPinningStatus = null,Object? hardwareKeysStatus = null,Object? requestSigningStatus = null,Object? platformAttestationStatus = null,}) {
  return _then(_SecurityState(
isInitializing: null == isInitializing ? _self.isInitializing : isInitializing // ignore: cast_nullable_to_non_nullable
as bool,isCompromised: null == isCompromised ? _self.isCompromised : isCompromised // ignore: cast_nullable_to_non_nullable
as bool,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,sslPinningStatus: null == sslPinningStatus ? _self.sslPinningStatus : sslPinningStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,hardwareKeysStatus: null == hardwareKeysStatus ? _self.hardwareKeysStatus : hardwareKeysStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,requestSigningStatus: null == requestSigningStatus ? _self.requestSigningStatus : requestSigningStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,platformAttestationStatus: null == platformAttestationStatus ? _self.platformAttestationStatus : platformAttestationStatus // ignore: cast_nullable_to_non_nullable
as SecurityCheckStatus,
  ));
}


}

// dart format on
