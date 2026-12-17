// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_reminder_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledReminderModel {

@JsonKey(name: 'reminder_id') String? get reminderId; String? get audience;@JsonKey(name: 'scheduled_at') String? get scheduledAt; String? get status;@JsonKey(name: 'skip_reason') String? get skipReason;@JsonKey(name: 'reminded_count') int? get remindedCount;@JsonKey(name: 'messages_used') int? get messagesUsed;@JsonKey(name: 'sent_at') String? get sentAt;
/// Create a copy of ScheduledReminderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduledReminderModelCopyWith<ScheduledReminderModel> get copyWith => _$ScheduledReminderModelCopyWithImpl<ScheduledReminderModel>(this as ScheduledReminderModel, _$identity);

  /// Serializes this ScheduledReminderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScheduledReminderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledReminderModel&&(identical(other.reminderId, _this.reminderId) || other.reminderId == _this.reminderId)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.skipReason, _this.skipReason) || other.skipReason == _this.skipReason)&&(identical(other.remindedCount, _this.remindedCount) || other.remindedCount == _this.remindedCount)&&(identical(other.messagesUsed, _this.messagesUsed) || other.messagesUsed == _this.messagesUsed)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduledReminderModel;
  return Object.hash(runtimeType,_this.reminderId,_this.audience,_this.scheduledAt,_this.status,_this.skipReason,_this.remindedCount,_this.messagesUsed,_this.sentAt);
}

@override
String toString() {
  final _this = this as ScheduledReminderModel;
  return 'ScheduledReminderModel(reminderId: ${_this.reminderId}, audience: ${_this.audience}, scheduledAt: ${_this.scheduledAt}, status: ${_this.status}, skipReason: ${_this.skipReason}, remindedCount: ${_this.remindedCount}, messagesUsed: ${_this.messagesUsed}, sentAt: ${_this.sentAt})';
}


}

/// @nodoc
abstract mixin class $ScheduledReminderModelCopyWith<$Res>  {
  factory $ScheduledReminderModelCopyWith(ScheduledReminderModel value, $Res Function(ScheduledReminderModel) _then) = _$ScheduledReminderModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reminder_id') String? reminderId, String? audience,@JsonKey(name: 'scheduled_at') String? scheduledAt, String? status,@JsonKey(name: 'skip_reason') String? skipReason,@JsonKey(name: 'reminded_count') int? remindedCount,@JsonKey(name: 'messages_used') int? messagesUsed,@JsonKey(name: 'sent_at') String? sentAt
});




}
/// @nodoc
class _$ScheduledReminderModelCopyWithImpl<$Res>
    implements $ScheduledReminderModelCopyWith<$Res> {
  _$ScheduledReminderModelCopyWithImpl(this._self, this._then);

  final ScheduledReminderModel _self;
  final $Res Function(ScheduledReminderModel) _then;

/// Create a copy of ScheduledReminderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reminderId = freezed,Object? audience = freezed,Object? scheduledAt = freezed,Object? status = freezed,Object? skipReason = freezed,Object? remindedCount = freezed,Object? messagesUsed = freezed,Object? sentAt = freezed,}) {
  return _then(ScheduledReminderModel(
reminderId: freezed == reminderId ? _self.reminderId : reminderId // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,skipReason: freezed == skipReason ? _self.skipReason : skipReason // ignore: cast_nullable_to_non_nullable
as String?,remindedCount: freezed == remindedCount ? _self.remindedCount : remindedCount // ignore: cast_nullable_to_non_nullable
as int?,messagesUsed: freezed == messagesUsed ? _self.messagesUsed : messagesUsed // ignore: cast_nullable_to_non_nullable
as int?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduledReminderModel].
extension ScheduledReminderModelPatterns on ScheduledReminderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduledReminderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduledReminderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduledReminderModel value)  $default,){
final _that = this;
switch (_that) {
case _ScheduledReminderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduledReminderModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduledReminderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_id')  String? reminderId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'skip_reason')  String? skipReason, @JsonKey(name: 'reminded_count')  int? remindedCount, @JsonKey(name: 'messages_used')  int? messagesUsed, @JsonKey(name: 'sent_at')  String? sentAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduledReminderModel() when $default != null:
return $default(_that.reminderId,_that.audience,_that.scheduledAt,_that.status,_that.skipReason,_that.remindedCount,_that.messagesUsed,_that.sentAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_id')  String? reminderId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'skip_reason')  String? skipReason, @JsonKey(name: 'reminded_count')  int? remindedCount, @JsonKey(name: 'messages_used')  int? messagesUsed, @JsonKey(name: 'sent_at')  String? sentAt)  $default,) {final _that = this;
switch (_that) {
case _ScheduledReminderModel():
return $default(_that.reminderId,_that.audience,_that.scheduledAt,_that.status,_that.skipReason,_that.remindedCount,_that.messagesUsed,_that.sentAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reminder_id')  String? reminderId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'skip_reason')  String? skipReason, @JsonKey(name: 'reminded_count')  int? remindedCount, @JsonKey(name: 'messages_used')  int? messagesUsed, @JsonKey(name: 'sent_at')  String? sentAt)?  $default,) {final _that = this;
switch (_that) {
case _ScheduledReminderModel() when $default != null:
return $default(_that.reminderId,_that.audience,_that.scheduledAt,_that.status,_that.skipReason,_that.remindedCount,_that.messagesUsed,_that.sentAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduledReminderModel implements ScheduledReminderModel {
  const _ScheduledReminderModel({@JsonKey(name: 'reminder_id') this.reminderId, this.audience, @JsonKey(name: 'scheduled_at') this.scheduledAt, this.status, @JsonKey(name: 'skip_reason') this.skipReason, @JsonKey(name: 'reminded_count') this.remindedCount, @JsonKey(name: 'messages_used') this.messagesUsed, @JsonKey(name: 'sent_at') this.sentAt});
  factory _ScheduledReminderModel.fromJson(Map<String, dynamic> json) => _$ScheduledReminderModelFromJson(json);

@override@JsonKey(name: 'reminder_id') final  String? reminderId;
@override final  String? audience;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override final  String? status;
@override@JsonKey(name: 'skip_reason') final  String? skipReason;
@override@JsonKey(name: 'reminded_count') final  int? remindedCount;
@override@JsonKey(name: 'messages_used') final  int? messagesUsed;
@override@JsonKey(name: 'sent_at') final  String? sentAt;

/// Create a copy of ScheduledReminderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduledReminderModelCopyWith<_ScheduledReminderModel> get copyWith => __$ScheduledReminderModelCopyWithImpl<_ScheduledReminderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduledReminderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduledReminderModel&&(identical(other.reminderId, reminderId) || other.reminderId == reminderId)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.skipReason, skipReason) || other.skipReason == skipReason)&&(identical(other.remindedCount, remindedCount) || other.remindedCount == remindedCount)&&(identical(other.messagesUsed, messagesUsed) || other.messagesUsed == messagesUsed)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reminderId,audience,scheduledAt,status,skipReason,remindedCount,messagesUsed,sentAt);
}

@override
String toString() {
    return 'ScheduledReminderModel(reminderId: $reminderId, audience: $audience, scheduledAt: $scheduledAt, status: $status, skipReason: $skipReason, remindedCount: $remindedCount, messagesUsed: $messagesUsed, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class _$ScheduledReminderModelCopyWith<$Res> implements $ScheduledReminderModelCopyWith<$Res> {
  factory _$ScheduledReminderModelCopyWith(_ScheduledReminderModel value, $Res Function(_ScheduledReminderModel) _then) = __$ScheduledReminderModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reminder_id') String? reminderId, String? audience,@JsonKey(name: 'scheduled_at') String? scheduledAt, String? status,@JsonKey(name: 'skip_reason') String? skipReason,@JsonKey(name: 'reminded_count') int? remindedCount,@JsonKey(name: 'messages_used') int? messagesUsed,@JsonKey(name: 'sent_at') String? sentAt
});




}
/// @nodoc
class __$ScheduledReminderModelCopyWithImpl<$Res>
    implements _$ScheduledReminderModelCopyWith<$Res> {
  __$ScheduledReminderModelCopyWithImpl(this._self, this._then);

  final _ScheduledReminderModel _self;
  final $Res Function(_ScheduledReminderModel) _then;

/// Create a copy of ScheduledReminderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reminderId = freezed,Object? audience = freezed,Object? scheduledAt = freezed,Object? status = freezed,Object? skipReason = freezed,Object? remindedCount = freezed,Object? messagesUsed = freezed,Object? sentAt = freezed,}) {
  return _then(_ScheduledReminderModel(
reminderId: freezed == reminderId ? _self.reminderId : reminderId // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,skipReason: freezed == skipReason ? _self.skipReason : skipReason // ignore: cast_nullable_to_non_nullable
as String?,remindedCount: freezed == remindedCount ? _self.remindedCount : remindedCount // ignore: cast_nullable_to_non_nullable
as int?,messagesUsed: freezed == messagesUsed ? _self.messagesUsed : messagesUsed // ignore: cast_nullable_to_non_nullable
as int?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
