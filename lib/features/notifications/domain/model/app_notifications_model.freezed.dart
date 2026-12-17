// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_notifications_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppNotificationsModel {

 String? get subject; String? get content; String? get creation;
/// Create a copy of AppNotificationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationsModelCopyWith<AppNotificationsModel> get copyWith => _$AppNotificationsModelCopyWithImpl<AppNotificationsModel>(this as AppNotificationsModel, _$identity);

  /// Serializes this AppNotificationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppNotificationsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotificationsModel&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.creation, _this.creation) || other.creation == _this.creation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppNotificationsModel;
  return Object.hash(runtimeType,_this.subject,_this.content,_this.creation);
}

@override
String toString() {
  final _this = this as AppNotificationsModel;
  return 'AppNotificationsModel(subject: ${_this.subject}, content: ${_this.content}, creation: ${_this.creation})';
}


}

/// @nodoc
abstract mixin class $AppNotificationsModelCopyWith<$Res>  {
  factory $AppNotificationsModelCopyWith(AppNotificationsModel value, $Res Function(AppNotificationsModel) _then) = _$AppNotificationsModelCopyWithImpl;
@useResult
$Res call({
 String? subject, String? content, String? creation
});




}
/// @nodoc
class _$AppNotificationsModelCopyWithImpl<$Res>
    implements $AppNotificationsModelCopyWith<$Res> {
  _$AppNotificationsModelCopyWithImpl(this._self, this._then);

  final AppNotificationsModel _self;
  final $Res Function(AppNotificationsModel) _then;

/// Create a copy of AppNotificationsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = freezed,Object? content = freezed,Object? creation = freezed,}) {
  return _then(AppNotificationsModel(
subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,creation: freezed == creation ? _self.creation : creation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotificationsModel].
extension AppNotificationsModelPatterns on AppNotificationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotificationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotificationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotificationsModel value)  $default,){
final _that = this;
switch (_that) {
case _AppNotificationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotificationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotificationsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? subject,  String? content,  String? creation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotificationsModel() when $default != null:
return $default(_that.subject,_that.content,_that.creation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? subject,  String? content,  String? creation)  $default,) {final _that = this;
switch (_that) {
case _AppNotificationsModel():
return $default(_that.subject,_that.content,_that.creation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? subject,  String? content,  String? creation)?  $default,) {final _that = this;
switch (_that) {
case _AppNotificationsModel() when $default != null:
return $default(_that.subject,_that.content,_that.creation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotificationsModel implements AppNotificationsModel {
  const _AppNotificationsModel({this.subject, this.content, this.creation});
  factory _AppNotificationsModel.fromJson(Map<String, dynamic> json) => _$AppNotificationsModelFromJson(json);

@override final  String? subject;
@override final  String? content;
@override final  String? creation;

/// Create a copy of AppNotificationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationsModelCopyWith<_AppNotificationsModel> get copyWith => __$AppNotificationsModelCopyWithImpl<_AppNotificationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotificationsModel&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.content, content) || other.content == content)&&(identical(other.creation, creation) || other.creation == creation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subject,content,creation);
}

@override
String toString() {
    return 'AppNotificationsModel(subject: $subject, content: $content, creation: $creation)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationsModelCopyWith<$Res> implements $AppNotificationsModelCopyWith<$Res> {
  factory _$AppNotificationsModelCopyWith(_AppNotificationsModel value, $Res Function(_AppNotificationsModel) _then) = __$AppNotificationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? subject, String? content, String? creation
});




}
/// @nodoc
class __$AppNotificationsModelCopyWithImpl<$Res>
    implements _$AppNotificationsModelCopyWith<$Res> {
  __$AppNotificationsModelCopyWithImpl(this._self, this._then);

  final _AppNotificationsModel _self;
  final $Res Function(_AppNotificationsModel) _then;

/// Create a copy of AppNotificationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = freezed,Object? content = freezed,Object? creation = freezed,}) {
  return _then(_AppNotificationsModel(
subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,creation: freezed == creation ? _self.creation : creation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
