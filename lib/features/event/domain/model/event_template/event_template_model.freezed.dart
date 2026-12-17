// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_template_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventTemplateModel {

 String? get name;@JsonKey(name: 'template_name') String? get templateName;@JsonKey(name: 'occasion_type') String? get occasionType;@JsonKey(name: 'header_type') String? get headerType; String? get footer; String? get message; String? get image; List<EventTemplateButtonModel> get buttons;
/// Create a copy of EventTemplateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventTemplateModelCopyWith<EventTemplateModel> get copyWith => _$EventTemplateModelCopyWithImpl<EventTemplateModel>(this as EventTemplateModel, _$identity);

  /// Serializes this EventTemplateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventTemplateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventTemplateModel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.templateName, _this.templateName) || other.templateName == _this.templateName)&&(identical(other.occasionType, _this.occasionType) || other.occasionType == _this.occasionType)&&(identical(other.headerType, _this.headerType) || other.headerType == _this.headerType)&&(identical(other.footer, _this.footer) || other.footer == _this.footer)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.buttons, _this.buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventTemplateModel;
  return Object.hash(runtimeType,_this.name,_this.templateName,_this.occasionType,_this.headerType,_this.footer,_this.message,_this.image,const DeepCollectionEquality().hash(_this.buttons));
}

@override
String toString() {
  final _this = this as EventTemplateModel;
  return 'EventTemplateModel(name: ${_this.name}, templateName: ${_this.templateName}, occasionType: ${_this.occasionType}, headerType: ${_this.headerType}, footer: ${_this.footer}, message: ${_this.message}, image: ${_this.image}, buttons: ${_this.buttons})';
}


}

/// @nodoc
abstract mixin class $EventTemplateModelCopyWith<$Res>  {
  factory $EventTemplateModelCopyWith(EventTemplateModel value, $Res Function(EventTemplateModel) _then) = _$EventTemplateModelCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'template_name') String? templateName,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'header_type') String? headerType, String? footer, String? message, String? image, List<EventTemplateButtonModel> buttons
});




}
/// @nodoc
class _$EventTemplateModelCopyWithImpl<$Res>
    implements $EventTemplateModelCopyWith<$Res> {
  _$EventTemplateModelCopyWithImpl(this._self, this._then);

  final EventTemplateModel _self;
  final $Res Function(EventTemplateModel) _then;

/// Create a copy of EventTemplateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? templateName = freezed,Object? occasionType = freezed,Object? headerType = freezed,Object? footer = freezed,Object? message = freezed,Object? image = freezed,Object? buttons = null,}) {
  return _then(EventTemplateModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<EventTemplateButtonModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventTemplateModel].
extension EventTemplateModelPatterns on EventTemplateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventTemplateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventTemplateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventTemplateModel value)  $default,){
final _that = this;
switch (_that) {
case _EventTemplateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventTemplateModel value)?  $default,){
final _that = this;
switch (_that) {
case _EventTemplateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'header_type')  String? headerType,  String? footer,  String? message,  String? image,  List<EventTemplateButtonModel> buttons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventTemplateModel() when $default != null:
return $default(_that.name,_that.templateName,_that.occasionType,_that.headerType,_that.footer,_that.message,_that.image,_that.buttons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'header_type')  String? headerType,  String? footer,  String? message,  String? image,  List<EventTemplateButtonModel> buttons)  $default,) {final _that = this;
switch (_that) {
case _EventTemplateModel():
return $default(_that.name,_that.templateName,_that.occasionType,_that.headerType,_that.footer,_that.message,_that.image,_that.buttons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'header_type')  String? headerType,  String? footer,  String? message,  String? image,  List<EventTemplateButtonModel> buttons)?  $default,) {final _that = this;
switch (_that) {
case _EventTemplateModel() when $default != null:
return $default(_that.name,_that.templateName,_that.occasionType,_that.headerType,_that.footer,_that.message,_that.image,_that.buttons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventTemplateModel implements EventTemplateModel {
  const _EventTemplateModel({this.name, @JsonKey(name: 'template_name') this.templateName, @JsonKey(name: 'occasion_type') this.occasionType, @JsonKey(name: 'header_type') this.headerType, this.footer, this.message, this.image,  List<EventTemplateButtonModel> buttons = const <EventTemplateButtonModel>[]}): _buttons = buttons;
  factory _EventTemplateModel.fromJson(Map<String, dynamic> json) => _$EventTemplateModelFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'template_name') final  String? templateName;
@override@JsonKey(name: 'occasion_type') final  String? occasionType;
@override@JsonKey(name: 'header_type') final  String? headerType;
@override final  String? footer;
@override final  String? message;
@override final  String? image;
 final  List<EventTemplateButtonModel> _buttons;
@override@JsonKey() List<EventTemplateButtonModel> get buttons {
  if (_buttons is EqualUnmodifiableListView) return _buttons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buttons);
}


/// Create a copy of EventTemplateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventTemplateModelCopyWith<_EventTemplateModel> get copyWith => __$EventTemplateModelCopyWithImpl<_EventTemplateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventTemplateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventTemplateModel&&(identical(other.name, name) || other.name == name)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.occasionType, occasionType) || other.occasionType == occasionType)&&(identical(other.headerType, headerType) || other.headerType == headerType)&&(identical(other.footer, footer) || other.footer == footer)&&(identical(other.message, message) || other.message == message)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.buttons, _buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,templateName,occasionType,headerType,footer,message,image,const DeepCollectionEquality().hash(_buttons));
}

@override
String toString() {
    return 'EventTemplateModel(name: $name, templateName: $templateName, occasionType: $occasionType, headerType: $headerType, footer: $footer, message: $message, image: $image, buttons: $buttons)';
}


}

/// @nodoc
abstract mixin class _$EventTemplateModelCopyWith<$Res> implements $EventTemplateModelCopyWith<$Res> {
  factory _$EventTemplateModelCopyWith(_EventTemplateModel value, $Res Function(_EventTemplateModel) _then) = __$EventTemplateModelCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'template_name') String? templateName,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'header_type') String? headerType, String? footer, String? message, String? image, List<EventTemplateButtonModel> buttons
});




}
/// @nodoc
class __$EventTemplateModelCopyWithImpl<$Res>
    implements _$EventTemplateModelCopyWith<$Res> {
  __$EventTemplateModelCopyWithImpl(this._self, this._then);

  final _EventTemplateModel _self;
  final $Res Function(_EventTemplateModel) _then;

/// Create a copy of EventTemplateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? templateName = freezed,Object? occasionType = freezed,Object? headerType = freezed,Object? footer = freezed,Object? message = freezed,Object? image = freezed,Object? buttons = null,}) {
  return _then(_EventTemplateModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self._buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<EventTemplateButtonModel>,
  ));
}


}


/// @nodoc
mixin _$EventTemplateButtonModel {

@JsonKey(name: 'button_type') String? get buttonType;@JsonKey(name: 'button_label') String? get buttonLabel;@JsonKey(name: 'action_type') String? get actionType;@JsonKey(name: 'phone_number') String? get phoneNumber;@JsonKey(name: 'website_url') String? get websiteUrl; String? get flow;@JsonKey(name: 'linked_template') EventTemplateModel? get linkedTemplate;
/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventTemplateButtonModelCopyWith<EventTemplateButtonModel> get copyWith => _$EventTemplateButtonModelCopyWithImpl<EventTemplateButtonModel>(this as EventTemplateButtonModel, _$identity);

  /// Serializes this EventTemplateButtonModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventTemplateButtonModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventTemplateButtonModel&&(identical(other.buttonType, _this.buttonType) || other.buttonType == _this.buttonType)&&(identical(other.buttonLabel, _this.buttonLabel) || other.buttonLabel == _this.buttonLabel)&&(identical(other.actionType, _this.actionType) || other.actionType == _this.actionType)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.websiteUrl, _this.websiteUrl) || other.websiteUrl == _this.websiteUrl)&&(identical(other.flow, _this.flow) || other.flow == _this.flow)&&(identical(other.linkedTemplate, _this.linkedTemplate) || other.linkedTemplate == _this.linkedTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventTemplateButtonModel;
  return Object.hash(runtimeType,_this.buttonType,_this.buttonLabel,_this.actionType,_this.phoneNumber,_this.websiteUrl,_this.flow,_this.linkedTemplate);
}

@override
String toString() {
  final _this = this as EventTemplateButtonModel;
  return 'EventTemplateButtonModel(buttonType: ${_this.buttonType}, buttonLabel: ${_this.buttonLabel}, actionType: ${_this.actionType}, phoneNumber: ${_this.phoneNumber}, websiteUrl: ${_this.websiteUrl}, flow: ${_this.flow}, linkedTemplate: ${_this.linkedTemplate})';
}


}

/// @nodoc
abstract mixin class $EventTemplateButtonModelCopyWith<$Res>  {
  factory $EventTemplateButtonModelCopyWith(EventTemplateButtonModel value, $Res Function(EventTemplateButtonModel) _then) = _$EventTemplateButtonModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'button_type') String? buttonType,@JsonKey(name: 'button_label') String? buttonLabel,@JsonKey(name: 'action_type') String? actionType,@JsonKey(name: 'phone_number') String? phoneNumber,@JsonKey(name: 'website_url') String? websiteUrl, String? flow,@JsonKey(name: 'linked_template') EventTemplateModel? linkedTemplate
});


$EventTemplateModelCopyWith<$Res>? get linkedTemplate;

}
/// @nodoc
class _$EventTemplateButtonModelCopyWithImpl<$Res>
    implements $EventTemplateButtonModelCopyWith<$Res> {
  _$EventTemplateButtonModelCopyWithImpl(this._self, this._then);

  final EventTemplateButtonModel _self;
  final $Res Function(EventTemplateButtonModel) _then;

/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buttonType = freezed,Object? buttonLabel = freezed,Object? actionType = freezed,Object? phoneNumber = freezed,Object? websiteUrl = freezed,Object? flow = freezed,Object? linkedTemplate = freezed,}) {
  return _then(EventTemplateButtonModel(
buttonType: freezed == buttonType ? _self.buttonType : buttonType // ignore: cast_nullable_to_non_nullable
as String?,buttonLabel: freezed == buttonLabel ? _self.buttonLabel : buttonLabel // ignore: cast_nullable_to_non_nullable
as String?,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,websiteUrl: freezed == websiteUrl ? _self.websiteUrl : websiteUrl // ignore: cast_nullable_to_non_nullable
as String?,flow: freezed == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as String?,linkedTemplate: freezed == linkedTemplate ? _self.linkedTemplate : linkedTemplate // ignore: cast_nullable_to_non_nullable
as EventTemplateModel?,
  ));
}
/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventTemplateModelCopyWith<$Res>? get linkedTemplate {
    if (_self.linkedTemplate == null) {
    return null;
  }

  return $EventTemplateModelCopyWith<$Res>(_self.linkedTemplate!, (value) {
    return _then(_self.copyWith(linkedTemplate: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventTemplateButtonModel].
extension EventTemplateButtonModelPatterns on EventTemplateButtonModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventTemplateButtonModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventTemplateButtonModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventTemplateButtonModel value)  $default,){
final _that = this;
switch (_that) {
case _EventTemplateButtonModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventTemplateButtonModel value)?  $default,){
final _that = this;
switch (_that) {
case _EventTemplateButtonModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'button_type')  String? buttonType, @JsonKey(name: 'button_label')  String? buttonLabel, @JsonKey(name: 'action_type')  String? actionType, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'website_url')  String? websiteUrl,  String? flow, @JsonKey(name: 'linked_template')  EventTemplateModel? linkedTemplate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventTemplateButtonModel() when $default != null:
return $default(_that.buttonType,_that.buttonLabel,_that.actionType,_that.phoneNumber,_that.websiteUrl,_that.flow,_that.linkedTemplate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'button_type')  String? buttonType, @JsonKey(name: 'button_label')  String? buttonLabel, @JsonKey(name: 'action_type')  String? actionType, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'website_url')  String? websiteUrl,  String? flow, @JsonKey(name: 'linked_template')  EventTemplateModel? linkedTemplate)  $default,) {final _that = this;
switch (_that) {
case _EventTemplateButtonModel():
return $default(_that.buttonType,_that.buttonLabel,_that.actionType,_that.phoneNumber,_that.websiteUrl,_that.flow,_that.linkedTemplate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'button_type')  String? buttonType, @JsonKey(name: 'button_label')  String? buttonLabel, @JsonKey(name: 'action_type')  String? actionType, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'website_url')  String? websiteUrl,  String? flow, @JsonKey(name: 'linked_template')  EventTemplateModel? linkedTemplate)?  $default,) {final _that = this;
switch (_that) {
case _EventTemplateButtonModel() when $default != null:
return $default(_that.buttonType,_that.buttonLabel,_that.actionType,_that.phoneNumber,_that.websiteUrl,_that.flow,_that.linkedTemplate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventTemplateButtonModel implements EventTemplateButtonModel {
  const _EventTemplateButtonModel({@JsonKey(name: 'button_type') this.buttonType, @JsonKey(name: 'button_label') this.buttonLabel, @JsonKey(name: 'action_type') this.actionType, @JsonKey(name: 'phone_number') this.phoneNumber, @JsonKey(name: 'website_url') this.websiteUrl, this.flow, @JsonKey(name: 'linked_template') this.linkedTemplate});
  factory _EventTemplateButtonModel.fromJson(Map<String, dynamic> json) => _$EventTemplateButtonModelFromJson(json);

@override@JsonKey(name: 'button_type') final  String? buttonType;
@override@JsonKey(name: 'button_label') final  String? buttonLabel;
@override@JsonKey(name: 'action_type') final  String? actionType;
@override@JsonKey(name: 'phone_number') final  String? phoneNumber;
@override@JsonKey(name: 'website_url') final  String? websiteUrl;
@override final  String? flow;
@override@JsonKey(name: 'linked_template') final  EventTemplateModel? linkedTemplate;

/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventTemplateButtonModelCopyWith<_EventTemplateButtonModel> get copyWith => __$EventTemplateButtonModelCopyWithImpl<_EventTemplateButtonModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventTemplateButtonModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventTemplateButtonModel&&(identical(other.buttonType, buttonType) || other.buttonType == buttonType)&&(identical(other.buttonLabel, buttonLabel) || other.buttonLabel == buttonLabel)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.websiteUrl, websiteUrl) || other.websiteUrl == websiteUrl)&&(identical(other.flow, flow) || other.flow == flow)&&(identical(other.linkedTemplate, linkedTemplate) || other.linkedTemplate == linkedTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,buttonType,buttonLabel,actionType,phoneNumber,websiteUrl,flow,linkedTemplate);
}

@override
String toString() {
    return 'EventTemplateButtonModel(buttonType: $buttonType, buttonLabel: $buttonLabel, actionType: $actionType, phoneNumber: $phoneNumber, websiteUrl: $websiteUrl, flow: $flow, linkedTemplate: $linkedTemplate)';
}


}

/// @nodoc
abstract mixin class _$EventTemplateButtonModelCopyWith<$Res> implements $EventTemplateButtonModelCopyWith<$Res> {
  factory _$EventTemplateButtonModelCopyWith(_EventTemplateButtonModel value, $Res Function(_EventTemplateButtonModel) _then) = __$EventTemplateButtonModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'button_type') String? buttonType,@JsonKey(name: 'button_label') String? buttonLabel,@JsonKey(name: 'action_type') String? actionType,@JsonKey(name: 'phone_number') String? phoneNumber,@JsonKey(name: 'website_url') String? websiteUrl, String? flow,@JsonKey(name: 'linked_template') EventTemplateModel? linkedTemplate
});


@override $EventTemplateModelCopyWith<$Res>? get linkedTemplate;

}
/// @nodoc
class __$EventTemplateButtonModelCopyWithImpl<$Res>
    implements _$EventTemplateButtonModelCopyWith<$Res> {
  __$EventTemplateButtonModelCopyWithImpl(this._self, this._then);

  final _EventTemplateButtonModel _self;
  final $Res Function(_EventTemplateButtonModel) _then;

/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buttonType = freezed,Object? buttonLabel = freezed,Object? actionType = freezed,Object? phoneNumber = freezed,Object? websiteUrl = freezed,Object? flow = freezed,Object? linkedTemplate = freezed,}) {
  return _then(_EventTemplateButtonModel(
buttonType: freezed == buttonType ? _self.buttonType : buttonType // ignore: cast_nullable_to_non_nullable
as String?,buttonLabel: freezed == buttonLabel ? _self.buttonLabel : buttonLabel // ignore: cast_nullable_to_non_nullable
as String?,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,websiteUrl: freezed == websiteUrl ? _self.websiteUrl : websiteUrl // ignore: cast_nullable_to_non_nullable
as String?,flow: freezed == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as String?,linkedTemplate: freezed == linkedTemplate ? _self.linkedTemplate : linkedTemplate // ignore: cast_nullable_to_non_nullable
as EventTemplateModel?,
  ));
}

/// Create a copy of EventTemplateButtonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventTemplateModelCopyWith<$Res>? get linkedTemplate {
    if (_self.linkedTemplate == null) {
    return null;
  }

  return $EventTemplateModelCopyWith<$Res>(_self.linkedTemplate!, (value) {
    return _then(_self.copyWith(linkedTemplate: value));
  });
}
}

// dart format on
