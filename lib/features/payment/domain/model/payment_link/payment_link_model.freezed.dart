// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_link_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentLinkModel {

/// The checkout page opened in the web view.
@JsonKey(name: 'payment_url') String? get paymentUrl;/// Id of this payment, used to ask for its result.
@JsonKey(name: 'online_payment') String? get onlinePayment;
/// Create a copy of PaymentLinkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentLinkModelCopyWith<PaymentLinkModel> get copyWith => _$PaymentLinkModelCopyWithImpl<PaymentLinkModel>(this as PaymentLinkModel, _$identity);

  /// Serializes this PaymentLinkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentLinkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentLinkModel&&(identical(other.paymentUrl, _this.paymentUrl) || other.paymentUrl == _this.paymentUrl)&&(identical(other.onlinePayment, _this.onlinePayment) || other.onlinePayment == _this.onlinePayment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentLinkModel;
  return Object.hash(runtimeType,_this.paymentUrl,_this.onlinePayment);
}

@override
String toString() {
  final _this = this as PaymentLinkModel;
  return 'PaymentLinkModel(paymentUrl: ${_this.paymentUrl}, onlinePayment: ${_this.onlinePayment})';
}


}

/// @nodoc
abstract mixin class $PaymentLinkModelCopyWith<$Res>  {
  factory $PaymentLinkModelCopyWith(PaymentLinkModel value, $Res Function(PaymentLinkModel) _then) = _$PaymentLinkModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'payment_url') String? paymentUrl,@JsonKey(name: 'online_payment') String? onlinePayment
});




}
/// @nodoc
class _$PaymentLinkModelCopyWithImpl<$Res>
    implements $PaymentLinkModelCopyWith<$Res> {
  _$PaymentLinkModelCopyWithImpl(this._self, this._then);

  final PaymentLinkModel _self;
  final $Res Function(PaymentLinkModel) _then;

/// Create a copy of PaymentLinkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentUrl = freezed,Object? onlinePayment = freezed,}) {
  return _then(PaymentLinkModel(
paymentUrl: freezed == paymentUrl ? _self.paymentUrl : paymentUrl // ignore: cast_nullable_to_non_nullable
as String?,onlinePayment: freezed == onlinePayment ? _self.onlinePayment : onlinePayment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentLinkModel].
extension PaymentLinkModelPatterns on PaymentLinkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentLinkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentLinkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentLinkModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentLinkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentLinkModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentLinkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_url')  String? paymentUrl, @JsonKey(name: 'online_payment')  String? onlinePayment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentLinkModel() when $default != null:
return $default(_that.paymentUrl,_that.onlinePayment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_url')  String? paymentUrl, @JsonKey(name: 'online_payment')  String? onlinePayment)  $default,) {final _that = this;
switch (_that) {
case _PaymentLinkModel():
return $default(_that.paymentUrl,_that.onlinePayment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'payment_url')  String? paymentUrl, @JsonKey(name: 'online_payment')  String? onlinePayment)?  $default,) {final _that = this;
switch (_that) {
case _PaymentLinkModel() when $default != null:
return $default(_that.paymentUrl,_that.onlinePayment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentLinkModel implements PaymentLinkModel {
  const _PaymentLinkModel({@JsonKey(name: 'payment_url') this.paymentUrl, @JsonKey(name: 'online_payment') this.onlinePayment});
  factory _PaymentLinkModel.fromJson(Map<String, dynamic> json) => _$PaymentLinkModelFromJson(json);

/// The checkout page opened in the web view.
@override@JsonKey(name: 'payment_url') final  String? paymentUrl;
/// Id of this payment, used to ask for its result.
@override@JsonKey(name: 'online_payment') final  String? onlinePayment;

/// Create a copy of PaymentLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentLinkModelCopyWith<_PaymentLinkModel> get copyWith => __$PaymentLinkModelCopyWithImpl<_PaymentLinkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentLinkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentLinkModel&&(identical(other.paymentUrl, paymentUrl) || other.paymentUrl == paymentUrl)&&(identical(other.onlinePayment, onlinePayment) || other.onlinePayment == onlinePayment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,paymentUrl,onlinePayment);
}

@override
String toString() {
    return 'PaymentLinkModel(paymentUrl: $paymentUrl, onlinePayment: $onlinePayment)';
}


}

/// @nodoc
abstract mixin class _$PaymentLinkModelCopyWith<$Res> implements $PaymentLinkModelCopyWith<$Res> {
  factory _$PaymentLinkModelCopyWith(_PaymentLinkModel value, $Res Function(_PaymentLinkModel) _then) = __$PaymentLinkModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'payment_url') String? paymentUrl,@JsonKey(name: 'online_payment') String? onlinePayment
});




}
/// @nodoc
class __$PaymentLinkModelCopyWithImpl<$Res>
    implements _$PaymentLinkModelCopyWith<$Res> {
  __$PaymentLinkModelCopyWithImpl(this._self, this._then);

  final _PaymentLinkModel _self;
  final $Res Function(_PaymentLinkModel) _then;

/// Create a copy of PaymentLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentUrl = freezed,Object? onlinePayment = freezed,}) {
  return _then(_PaymentLinkModel(
paymentUrl: freezed == paymentUrl ? _self.paymentUrl : paymentUrl // ignore: cast_nullable_to_non_nullable
as String?,onlinePayment: freezed == onlinePayment ? _self.onlinePayment : onlinePayment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
