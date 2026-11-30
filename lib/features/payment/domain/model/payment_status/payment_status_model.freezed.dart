// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentStatusModel {

@JsonKey(name: 'online_payment') String? get onlinePayment;/// `true` once the payment succeeded and the messages were added.
 bool get paid; String? get status;@JsonKey(name: 'gateway_status') String? get gatewayStatus;/// MyFatoorah's code when not paid (`MF002` declined, `MF006` cancelled).
@JsonKey(name: 'error_code') String? get errorCode;@JsonKey(name: 'messages_added') int? get messagesAdded;@JsonKey(name: 'messages_left') int? get messagesLeft;
/// Create a copy of PaymentStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentStatusModelCopyWith<PaymentStatusModel> get copyWith => _$PaymentStatusModelCopyWithImpl<PaymentStatusModel>(this as PaymentStatusModel, _$identity);

  /// Serializes this PaymentStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentStatusModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentStatusModel&&(identical(other.onlinePayment, _this.onlinePayment) || other.onlinePayment == _this.onlinePayment)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.gatewayStatus, _this.gatewayStatus) || other.gatewayStatus == _this.gatewayStatus)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&(identical(other.messagesAdded, _this.messagesAdded) || other.messagesAdded == _this.messagesAdded)&&(identical(other.messagesLeft, _this.messagesLeft) || other.messagesLeft == _this.messagesLeft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentStatusModel;
  return Object.hash(runtimeType,_this.onlinePayment,_this.paid,_this.status,_this.gatewayStatus,_this.errorCode,_this.messagesAdded,_this.messagesLeft);
}

@override
String toString() {
  final _this = this as PaymentStatusModel;
  return 'PaymentStatusModel(onlinePayment: ${_this.onlinePayment}, paid: ${_this.paid}, status: ${_this.status}, gatewayStatus: ${_this.gatewayStatus}, errorCode: ${_this.errorCode}, messagesAdded: ${_this.messagesAdded}, messagesLeft: ${_this.messagesLeft})';
}


}

/// @nodoc
abstract mixin class $PaymentStatusModelCopyWith<$Res>  {
  factory $PaymentStatusModelCopyWith(PaymentStatusModel value, $Res Function(PaymentStatusModel) _then) = _$PaymentStatusModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'online_payment') String? onlinePayment, bool paid, String? status,@JsonKey(name: 'gateway_status') String? gatewayStatus,@JsonKey(name: 'error_code') String? errorCode,@JsonKey(name: 'messages_added') int? messagesAdded,@JsonKey(name: 'messages_left') int? messagesLeft
});




}
/// @nodoc
class _$PaymentStatusModelCopyWithImpl<$Res>
    implements $PaymentStatusModelCopyWith<$Res> {
  _$PaymentStatusModelCopyWithImpl(this._self, this._then);

  final PaymentStatusModel _self;
  final $Res Function(PaymentStatusModel) _then;

/// Create a copy of PaymentStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? onlinePayment = freezed,Object? paid = null,Object? status = freezed,Object? gatewayStatus = freezed,Object? errorCode = freezed,Object? messagesAdded = freezed,Object? messagesLeft = freezed,}) {
  return _then(PaymentStatusModel(
onlinePayment: freezed == onlinePayment ? _self.onlinePayment : onlinePayment // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,gatewayStatus: freezed == gatewayStatus ? _self.gatewayStatus : gatewayStatus // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,messagesAdded: freezed == messagesAdded ? _self.messagesAdded : messagesAdded // ignore: cast_nullable_to_non_nullable
as int?,messagesLeft: freezed == messagesLeft ? _self.messagesLeft : messagesLeft // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentStatusModel].
extension PaymentStatusModelPatterns on PaymentStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'online_payment')  String? onlinePayment,  bool paid,  String? status, @JsonKey(name: 'gateway_status')  String? gatewayStatus, @JsonKey(name: 'error_code')  String? errorCode, @JsonKey(name: 'messages_added')  int? messagesAdded, @JsonKey(name: 'messages_left')  int? messagesLeft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentStatusModel() when $default != null:
return $default(_that.onlinePayment,_that.paid,_that.status,_that.gatewayStatus,_that.errorCode,_that.messagesAdded,_that.messagesLeft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'online_payment')  String? onlinePayment,  bool paid,  String? status, @JsonKey(name: 'gateway_status')  String? gatewayStatus, @JsonKey(name: 'error_code')  String? errorCode, @JsonKey(name: 'messages_added')  int? messagesAdded, @JsonKey(name: 'messages_left')  int? messagesLeft)  $default,) {final _that = this;
switch (_that) {
case _PaymentStatusModel():
return $default(_that.onlinePayment,_that.paid,_that.status,_that.gatewayStatus,_that.errorCode,_that.messagesAdded,_that.messagesLeft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'online_payment')  String? onlinePayment,  bool paid,  String? status, @JsonKey(name: 'gateway_status')  String? gatewayStatus, @JsonKey(name: 'error_code')  String? errorCode, @JsonKey(name: 'messages_added')  int? messagesAdded, @JsonKey(name: 'messages_left')  int? messagesLeft)?  $default,) {final _that = this;
switch (_that) {
case _PaymentStatusModel() when $default != null:
return $default(_that.onlinePayment,_that.paid,_that.status,_that.gatewayStatus,_that.errorCode,_that.messagesAdded,_that.messagesLeft);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentStatusModel implements PaymentStatusModel {
  const _PaymentStatusModel({@JsonKey(name: 'online_payment') this.onlinePayment, this.paid = false, this.status, @JsonKey(name: 'gateway_status') this.gatewayStatus, @JsonKey(name: 'error_code') this.errorCode, @JsonKey(name: 'messages_added') this.messagesAdded, @JsonKey(name: 'messages_left') this.messagesLeft});
  factory _PaymentStatusModel.fromJson(Map<String, dynamic> json) => _$PaymentStatusModelFromJson(json);

@override@JsonKey(name: 'online_payment') final  String? onlinePayment;
/// `true` once the payment succeeded and the messages were added.
@override@JsonKey() final  bool paid;
@override final  String? status;
@override@JsonKey(name: 'gateway_status') final  String? gatewayStatus;
/// MyFatoorah's code when not paid (`MF002` declined, `MF006` cancelled).
@override@JsonKey(name: 'error_code') final  String? errorCode;
@override@JsonKey(name: 'messages_added') final  int? messagesAdded;
@override@JsonKey(name: 'messages_left') final  int? messagesLeft;

/// Create a copy of PaymentStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentStatusModelCopyWith<_PaymentStatusModel> get copyWith => __$PaymentStatusModelCopyWithImpl<_PaymentStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentStatusModel&&(identical(other.onlinePayment, onlinePayment) || other.onlinePayment == onlinePayment)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.status, status) || other.status == status)&&(identical(other.gatewayStatus, gatewayStatus) || other.gatewayStatus == gatewayStatus)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.messagesAdded, messagesAdded) || other.messagesAdded == messagesAdded)&&(identical(other.messagesLeft, messagesLeft) || other.messagesLeft == messagesLeft));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,onlinePayment,paid,status,gatewayStatus,errorCode,messagesAdded,messagesLeft);
}

@override
String toString() {
    return 'PaymentStatusModel(onlinePayment: $onlinePayment, paid: $paid, status: $status, gatewayStatus: $gatewayStatus, errorCode: $errorCode, messagesAdded: $messagesAdded, messagesLeft: $messagesLeft)';
}


}

/// @nodoc
abstract mixin class _$PaymentStatusModelCopyWith<$Res> implements $PaymentStatusModelCopyWith<$Res> {
  factory _$PaymentStatusModelCopyWith(_PaymentStatusModel value, $Res Function(_PaymentStatusModel) _then) = __$PaymentStatusModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'online_payment') String? onlinePayment, bool paid, String? status,@JsonKey(name: 'gateway_status') String? gatewayStatus,@JsonKey(name: 'error_code') String? errorCode,@JsonKey(name: 'messages_added') int? messagesAdded,@JsonKey(name: 'messages_left') int? messagesLeft
});




}
/// @nodoc
class __$PaymentStatusModelCopyWithImpl<$Res>
    implements _$PaymentStatusModelCopyWith<$Res> {
  __$PaymentStatusModelCopyWithImpl(this._self, this._then);

  final _PaymentStatusModel _self;
  final $Res Function(_PaymentStatusModel) _then;

/// Create a copy of PaymentStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onlinePayment = freezed,Object? paid = null,Object? status = freezed,Object? gatewayStatus = freezed,Object? errorCode = freezed,Object? messagesAdded = freezed,Object? messagesLeft = freezed,}) {
  return _then(_PaymentStatusModel(
onlinePayment: freezed == onlinePayment ? _self.onlinePayment : onlinePayment // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,gatewayStatus: freezed == gatewayStatus ? _self.gatewayStatus : gatewayStatus // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,messagesAdded: freezed == messagesAdded ? _self.messagesAdded : messagesAdded // ignore: cast_nullable_to_non_nullable
as int?,messagesLeft: freezed == messagesLeft ? _self.messagesLeft : messagesLeft // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
