// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutState {

/// The MyFatoorah checkout (page address and payment id); idle
/// (`AsyncData(null)`) before opening.
 AsyncValue<PaymentLinkModel?> get paymentLink;/// Whether the payment went through (`true` paid, `false` declined or
/// cancelled), checked once the web view lands on the result page. Idle
/// (`AsyncData(null)`) until then.
 AsyncValue<bool?> get paymentResult;/// Whether the payment went through when the user leaves the checkout
/// before it reached the result page (`true` paid). Idle
/// (`AsyncData(null)`) until then.
 AsyncValue<bool?> get leaveCheck;
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStateCopyWith<CheckoutState> get copyWith => _$CheckoutStateCopyWithImpl<CheckoutState>(this as CheckoutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState&&(identical(other.paymentLink, _this.paymentLink) || other.paymentLink == _this.paymentLink)&&(identical(other.paymentResult, _this.paymentResult) || other.paymentResult == _this.paymentResult)&&(identical(other.leaveCheck, _this.leaveCheck) || other.leaveCheck == _this.leaveCheck));
}


@override
int get hashCode {
  final _this = this as CheckoutState;
  return Object.hash(runtimeType,_this.paymentLink,_this.paymentResult,_this.leaveCheck);
}

@override
String toString() {
  final _this = this as CheckoutState;
  return 'CheckoutState(paymentLink: ${_this.paymentLink}, paymentResult: ${_this.paymentResult}, leaveCheck: ${_this.leaveCheck})';
}


}

/// @nodoc
abstract mixin class $CheckoutStateCopyWith<$Res>  {
  factory $CheckoutStateCopyWith(CheckoutState value, $Res Function(CheckoutState) _then) = _$CheckoutStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<PaymentLinkModel?> paymentLink, AsyncValue<bool?> paymentResult, AsyncValue<bool?> leaveCheck
});




}
/// @nodoc
class _$CheckoutStateCopyWithImpl<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  _$CheckoutStateCopyWithImpl(this._self, this._then);

  final CheckoutState _self;
  final $Res Function(CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentLink = null,Object? paymentResult = null,Object? leaveCheck = null,}) {
  return _then(CheckoutState(
paymentLink: null == paymentLink ? _self.paymentLink : paymentLink // ignore: cast_nullable_to_non_nullable
as AsyncValue<PaymentLinkModel?>,paymentResult: null == paymentResult ? _self.paymentResult : paymentResult // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool?>,leaveCheck: null == leaveCheck ? _self.leaveCheck : leaveCheck // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool?>,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<PaymentLinkModel?> paymentLink,  AsyncValue<bool?> paymentResult,  AsyncValue<bool?> leaveCheck)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.paymentLink,_that.paymentResult,_that.leaveCheck);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<PaymentLinkModel?> paymentLink,  AsyncValue<bool?> paymentResult,  AsyncValue<bool?> leaveCheck)  $default,) {final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that.paymentLink,_that.paymentResult,_that.leaveCheck);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<PaymentLinkModel?> paymentLink,  AsyncValue<bool?> paymentResult,  AsyncValue<bool?> leaveCheck)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.paymentLink,_that.paymentResult,_that.leaveCheck);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutState implements CheckoutState {
  const _CheckoutState({this.paymentLink = const AsyncData(null), this.paymentResult = const AsyncData(null), this.leaveCheck = const AsyncData(null)});
  

/// The MyFatoorah checkout (page address and payment id); idle
/// (`AsyncData(null)`) before opening.
@override@JsonKey() final  AsyncValue<PaymentLinkModel?> paymentLink;
/// Whether the payment went through (`true` paid, `false` declined or
/// cancelled), checked once the web view lands on the result page. Idle
/// (`AsyncData(null)`) until then.
@override@JsonKey() final  AsyncValue<bool?> paymentResult;
/// Whether the payment went through when the user leaves the checkout
/// before it reached the result page (`true` paid). Idle
/// (`AsyncData(null)`) until then.
@override@JsonKey() final  AsyncValue<bool?> leaveCheck;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutStateCopyWith<_CheckoutState> get copyWith => __$CheckoutStateCopyWithImpl<_CheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutState&&(identical(other.paymentLink, paymentLink) || other.paymentLink == paymentLink)&&(identical(other.paymentResult, paymentResult) || other.paymentResult == paymentResult)&&(identical(other.leaveCheck, leaveCheck) || other.leaveCheck == leaveCheck));
}


@override
int get hashCode {
    return Object.hash(runtimeType,paymentLink,paymentResult,leaveCheck);
}

@override
String toString() {
    return 'CheckoutState(paymentLink: $paymentLink, paymentResult: $paymentResult, leaveCheck: $leaveCheck)';
}


}

/// @nodoc
abstract mixin class _$CheckoutStateCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$CheckoutStateCopyWith(_CheckoutState value, $Res Function(_CheckoutState) _then) = __$CheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<PaymentLinkModel?> paymentLink, AsyncValue<bool?> paymentResult, AsyncValue<bool?> leaveCheck
});




}
/// @nodoc
class __$CheckoutStateCopyWithImpl<$Res>
    implements _$CheckoutStateCopyWith<$Res> {
  __$CheckoutStateCopyWithImpl(this._self, this._then);

  final _CheckoutState _self;
  final $Res Function(_CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentLink = null,Object? paymentResult = null,Object? leaveCheck = null,}) {
  return _then(_CheckoutState(
paymentLink: null == paymentLink ? _self.paymentLink : paymentLink // ignore: cast_nullable_to_non_nullable
as AsyncValue<PaymentLinkModel?>,paymentResult: null == paymentResult ? _self.paymentResult : paymentResult // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool?>,leaveCheck: null == leaveCheck ? _self.leaveCheck : leaveCheck // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool?>,
  ));
}


}

// dart format on
