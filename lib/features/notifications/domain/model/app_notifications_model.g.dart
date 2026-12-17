// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notifications_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotificationsModel _$AppNotificationsModelFromJson(
  Map<String, dynamic> json,
) => _AppNotificationsModel(
  subject: json['subject'] as String?,
  content: json['content'] as String?,
  creation: json['creation'] as String?,
);

Map<String, dynamic> _$AppNotificationsModelToJson(
  _AppNotificationsModel instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'content': instance.content,
  'creation': instance.creation,
};
