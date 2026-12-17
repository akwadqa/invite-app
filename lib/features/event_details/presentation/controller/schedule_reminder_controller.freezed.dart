// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_reminder_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScheduleReminderState {

 ReminderAudience get audience;/// The picked day (Qatar time); `null` until picked.
 DateTime? get date;/// The picked time of [date]; `null` until picked.
 TimeOfDay? get time;/// Schedules or updates the reminder.
 AsyncValue<ScheduleReminderResultModel?> get submit;
/// Create a copy of ScheduleReminderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleReminderStateCopyWith<ScheduleReminderState> get copyWith => _$ScheduleReminderStateCopyWithImpl<ScheduleReminderState>(this as ScheduleReminderState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScheduleReminderState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleReminderState&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.submit, _this.submit) || other.submit == _this.submit));
}


@override
int get hashCode {
  final _this = this as ScheduleReminderState;
  return Object.hash(runtimeType,_this.audience,_this.date,_this.time,_this.submit);
}

@override
String toString() {
  final _this = this as ScheduleReminderState;
  return 'ScheduleReminderState(audience: ${_this.audience}, date: ${_this.date}, time: ${_this.time}, submit: ${_this.submit})';
}


}

/// @nodoc
abstract mixin class $ScheduleReminderStateCopyWith<$Res>  {
  factory $ScheduleReminderStateCopyWith(ScheduleReminderState value, $Res Function(ScheduleReminderState) _then) = _$ScheduleReminderStateCopyWithImpl;
@useResult
$Res call({
 ReminderAudience audience, DateTime? date, TimeOfDay? time, AsyncValue<ScheduleReminderResultModel?> submit
});




}
/// @nodoc
class _$ScheduleReminderStateCopyWithImpl<$Res>
    implements $ScheduleReminderStateCopyWith<$Res> {
  _$ScheduleReminderStateCopyWithImpl(this._self, this._then);

  final ScheduleReminderState _self;
  final $Res Function(ScheduleReminderState) _then;

/// Create a copy of ScheduleReminderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? audience = null,Object? date = freezed,Object? time = freezed,Object? submit = null,}) {
  return _then(ScheduleReminderState(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as ReminderAudience,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as TimeOfDay?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as AsyncValue<ScheduleReminderResultModel?>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleReminderState].
extension ScheduleReminderStatePatterns on ScheduleReminderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleReminderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleReminderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleReminderState value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleReminderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleReminderState value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleReminderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReminderAudience audience,  DateTime? date,  TimeOfDay? time,  AsyncValue<ScheduleReminderResultModel?> submit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleReminderState() when $default != null:
return $default(_that.audience,_that.date,_that.time,_that.submit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReminderAudience audience,  DateTime? date,  TimeOfDay? time,  AsyncValue<ScheduleReminderResultModel?> submit)  $default,) {final _that = this;
switch (_that) {
case _ScheduleReminderState():
return $default(_that.audience,_that.date,_that.time,_that.submit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReminderAudience audience,  DateTime? date,  TimeOfDay? time,  AsyncValue<ScheduleReminderResultModel?> submit)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleReminderState() when $default != null:
return $default(_that.audience,_that.date,_that.time,_that.submit);case _:
  return null;

}
}

}

/// @nodoc


class _ScheduleReminderState extends ScheduleReminderState {
  const _ScheduleReminderState({this.audience = ReminderAudience.noReply, this.date, this.time, this.submit = const AsyncData(null)}): super._();
  

@override@JsonKey() final  ReminderAudience audience;
/// The picked day (Qatar time); `null` until picked.
@override final  DateTime? date;
/// The picked time of [date]; `null` until picked.
@override final  TimeOfDay? time;
/// Schedules or updates the reminder.
@override@JsonKey() final  AsyncValue<ScheduleReminderResultModel?> submit;

/// Create a copy of ScheduleReminderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleReminderStateCopyWith<_ScheduleReminderState> get copyWith => __$ScheduleReminderStateCopyWithImpl<_ScheduleReminderState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleReminderState&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.date, date) || other.date == date)&&(identical(other.time, time) || other.time == time)&&(identical(other.submit, submit) || other.submit == submit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,audience,date,time,submit);
}

@override
String toString() {
    return 'ScheduleReminderState(audience: $audience, date: $date, time: $time, submit: $submit)';
}


}

/// @nodoc
abstract mixin class _$ScheduleReminderStateCopyWith<$Res> implements $ScheduleReminderStateCopyWith<$Res> {
  factory _$ScheduleReminderStateCopyWith(_ScheduleReminderState value, $Res Function(_ScheduleReminderState) _then) = __$ScheduleReminderStateCopyWithImpl;
@override @useResult
$Res call({
 ReminderAudience audience, DateTime? date, TimeOfDay? time, AsyncValue<ScheduleReminderResultModel?> submit
});




}
/// @nodoc
class __$ScheduleReminderStateCopyWithImpl<$Res>
    implements _$ScheduleReminderStateCopyWith<$Res> {
  __$ScheduleReminderStateCopyWithImpl(this._self, this._then);

  final _ScheduleReminderState _self;
  final $Res Function(_ScheduleReminderState) _then;

/// Create a copy of ScheduleReminderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? audience = null,Object? date = freezed,Object? time = freezed,Object? submit = null,}) {
  return _then(_ScheduleReminderState(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as ReminderAudience,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as TimeOfDay?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as AsyncValue<ScheduleReminderResultModel?>,
  ));
}


}

// dart format on
