// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_reminder_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduleReminderResultModel {

@JsonKey(name: 'reminder_id') String? get reminderId;@JsonKey(name: 'occasion_id') String? get occasionId; String? get audience;@JsonKey(name: 'scheduled_at') String? get scheduledAt; String? get status;/// Guests in the audience now; the real count is taken at send time.
@JsonKey(name: 'guests_count') int? get guestsCount;/// `true` when the balance does not cover [needed] today.
@JsonKey(name: 'balance_warning') bool? get balanceWarning; int? get needed; int? get available;
/// Create a copy of ScheduleReminderResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleReminderResultModelCopyWith<ScheduleReminderResultModel> get copyWith => _$ScheduleReminderResultModelCopyWithImpl<ScheduleReminderResultModel>(this as ScheduleReminderResultModel, _$identity);

  /// Serializes this ScheduleReminderResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScheduleReminderResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleReminderResultModel&&(identical(other.reminderId, _this.reminderId) || other.reminderId == _this.reminderId)&&(identical(other.occasionId, _this.occasionId) || other.occasionId == _this.occasionId)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.guestsCount, _this.guestsCount) || other.guestsCount == _this.guestsCount)&&(identical(other.balanceWarning, _this.balanceWarning) || other.balanceWarning == _this.balanceWarning)&&(identical(other.needed, _this.needed) || other.needed == _this.needed)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduleReminderResultModel;
  return Object.hash(runtimeType,_this.reminderId,_this.occasionId,_this.audience,_this.scheduledAt,_this.status,_this.guestsCount,_this.balanceWarning,_this.needed,_this.available);
}

@override
String toString() {
  final _this = this as ScheduleReminderResultModel;
  return 'ScheduleReminderResultModel(reminderId: ${_this.reminderId}, occasionId: ${_this.occasionId}, audience: ${_this.audience}, scheduledAt: ${_this.scheduledAt}, status: ${_this.status}, guestsCount: ${_this.guestsCount}, balanceWarning: ${_this.balanceWarning}, needed: ${_this.needed}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $ScheduleReminderResultModelCopyWith<$Res>  {
  factory $ScheduleReminderResultModelCopyWith(ScheduleReminderResultModel value, $Res Function(ScheduleReminderResultModel) _then) = _$ScheduleReminderResultModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reminder_id') String? reminderId,@JsonKey(name: 'occasion_id') String? occasionId, String? audience,@JsonKey(name: 'scheduled_at') String? scheduledAt, String? status,@JsonKey(name: 'guests_count') int? guestsCount,@JsonKey(name: 'balance_warning') bool? balanceWarning, int? needed, int? available
});




}
/// @nodoc
class _$ScheduleReminderResultModelCopyWithImpl<$Res>
    implements $ScheduleReminderResultModelCopyWith<$Res> {
  _$ScheduleReminderResultModelCopyWithImpl(this._self, this._then);

  final ScheduleReminderResultModel _self;
  final $Res Function(ScheduleReminderResultModel) _then;

/// Create a copy of ScheduleReminderResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reminderId = freezed,Object? occasionId = freezed,Object? audience = freezed,Object? scheduledAt = freezed,Object? status = freezed,Object? guestsCount = freezed,Object? balanceWarning = freezed,Object? needed = freezed,Object? available = freezed,}) {
  return _then(ScheduleReminderResultModel(
reminderId: freezed == reminderId ? _self.reminderId : reminderId // ignore: cast_nullable_to_non_nullable
as String?,occasionId: freezed == occasionId ? _self.occasionId : occasionId // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,guestsCount: freezed == guestsCount ? _self.guestsCount : guestsCount // ignore: cast_nullable_to_non_nullable
as int?,balanceWarning: freezed == balanceWarning ? _self.balanceWarning : balanceWarning // ignore: cast_nullable_to_non_nullable
as bool?,needed: freezed == needed ? _self.needed : needed // ignore: cast_nullable_to_non_nullable
as int?,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleReminderResultModel].
extension ScheduleReminderResultModelPatterns on ScheduleReminderResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleReminderResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleReminderResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleReminderResultModel value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleReminderResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleReminderResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleReminderResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_id')  String? reminderId, @JsonKey(name: 'occasion_id')  String? occasionId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'guests_count')  int? guestsCount, @JsonKey(name: 'balance_warning')  bool? balanceWarning,  int? needed,  int? available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleReminderResultModel() when $default != null:
return $default(_that.reminderId,_that.occasionId,_that.audience,_that.scheduledAt,_that.status,_that.guestsCount,_that.balanceWarning,_that.needed,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_id')  String? reminderId, @JsonKey(name: 'occasion_id')  String? occasionId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'guests_count')  int? guestsCount, @JsonKey(name: 'balance_warning')  bool? balanceWarning,  int? needed,  int? available)  $default,) {final _that = this;
switch (_that) {
case _ScheduleReminderResultModel():
return $default(_that.reminderId,_that.occasionId,_that.audience,_that.scheduledAt,_that.status,_that.guestsCount,_that.balanceWarning,_that.needed,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reminder_id')  String? reminderId, @JsonKey(name: 'occasion_id')  String? occasionId,  String? audience, @JsonKey(name: 'scheduled_at')  String? scheduledAt,  String? status, @JsonKey(name: 'guests_count')  int? guestsCount, @JsonKey(name: 'balance_warning')  bool? balanceWarning,  int? needed,  int? available)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleReminderResultModel() when $default != null:
return $default(_that.reminderId,_that.occasionId,_that.audience,_that.scheduledAt,_that.status,_that.guestsCount,_that.balanceWarning,_that.needed,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduleReminderResultModel implements ScheduleReminderResultModel {
  const _ScheduleReminderResultModel({@JsonKey(name: 'reminder_id') this.reminderId, @JsonKey(name: 'occasion_id') this.occasionId, this.audience, @JsonKey(name: 'scheduled_at') this.scheduledAt, this.status, @JsonKey(name: 'guests_count') this.guestsCount, @JsonKey(name: 'balance_warning') this.balanceWarning, this.needed, this.available});
  factory _ScheduleReminderResultModel.fromJson(Map<String, dynamic> json) => _$ScheduleReminderResultModelFromJson(json);

@override@JsonKey(name: 'reminder_id') final  String? reminderId;
@override@JsonKey(name: 'occasion_id') final  String? occasionId;
@override final  String? audience;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override final  String? status;
/// Guests in the audience now; the real count is taken at send time.
@override@JsonKey(name: 'guests_count') final  int? guestsCount;
/// `true` when the balance does not cover [needed] today.
@override@JsonKey(name: 'balance_warning') final  bool? balanceWarning;
@override final  int? needed;
@override final  int? available;

/// Create a copy of ScheduleReminderResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleReminderResultModelCopyWith<_ScheduleReminderResultModel> get copyWith => __$ScheduleReminderResultModelCopyWithImpl<_ScheduleReminderResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduleReminderResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleReminderResultModel&&(identical(other.reminderId, reminderId) || other.reminderId == reminderId)&&(identical(other.occasionId, occasionId) || other.occasionId == occasionId)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.guestsCount, guestsCount) || other.guestsCount == guestsCount)&&(identical(other.balanceWarning, balanceWarning) || other.balanceWarning == balanceWarning)&&(identical(other.needed, needed) || other.needed == needed)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reminderId,occasionId,audience,scheduledAt,status,guestsCount,balanceWarning,needed,available);
}

@override
String toString() {
    return 'ScheduleReminderResultModel(reminderId: $reminderId, occasionId: $occasionId, audience: $audience, scheduledAt: $scheduledAt, status: $status, guestsCount: $guestsCount, balanceWarning: $balanceWarning, needed: $needed, available: $available)';
}


}

/// @nodoc
abstract mixin class _$ScheduleReminderResultModelCopyWith<$Res> implements $ScheduleReminderResultModelCopyWith<$Res> {
  factory _$ScheduleReminderResultModelCopyWith(_ScheduleReminderResultModel value, $Res Function(_ScheduleReminderResultModel) _then) = __$ScheduleReminderResultModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reminder_id') String? reminderId,@JsonKey(name: 'occasion_id') String? occasionId, String? audience,@JsonKey(name: 'scheduled_at') String? scheduledAt, String? status,@JsonKey(name: 'guests_count') int? guestsCount,@JsonKey(name: 'balance_warning') bool? balanceWarning, int? needed, int? available
});




}
/// @nodoc
class __$ScheduleReminderResultModelCopyWithImpl<$Res>
    implements _$ScheduleReminderResultModelCopyWith<$Res> {
  __$ScheduleReminderResultModelCopyWithImpl(this._self, this._then);

  final _ScheduleReminderResultModel _self;
  final $Res Function(_ScheduleReminderResultModel) _then;

/// Create a copy of ScheduleReminderResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reminderId = freezed,Object? occasionId = freezed,Object? audience = freezed,Object? scheduledAt = freezed,Object? status = freezed,Object? guestsCount = freezed,Object? balanceWarning = freezed,Object? needed = freezed,Object? available = freezed,}) {
  return _then(_ScheduleReminderResultModel(
reminderId: freezed == reminderId ? _self.reminderId : reminderId // ignore: cast_nullable_to_non_nullable
as String?,occasionId: freezed == occasionId ? _self.occasionId : occasionId // ignore: cast_nullable_to_non_nullable
as String?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,guestsCount: freezed == guestsCount ? _self.guestsCount : guestsCount // ignore: cast_nullable_to_non_nullable
as int?,balanceWarning: freezed == balanceWarning ? _self.balanceWarning : balanceWarning // ignore: cast_nullable_to_non_nullable
as bool?,needed: freezed == needed ? _self.needed : needed // ignore: cast_nullable_to_non_nullable
as int?,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
