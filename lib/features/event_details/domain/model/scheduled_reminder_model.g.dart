// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_reminder_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduledReminderModel _$ScheduledReminderModelFromJson(
  Map<String, dynamic> json,
) => _ScheduledReminderModel(
  reminderId: json['reminder_id'] as String?,
  audience: json['audience'] as String?,
  scheduledAt: json['scheduled_at'] as String?,
  status: json['status'] as String?,
  skipReason: json['skip_reason'] as String?,
  remindedCount: (json['reminded_count'] as num?)?.toInt(),
  messagesUsed: (json['messages_used'] as num?)?.toInt(),
  sentAt: json['sent_at'] as String?,
);

Map<String, dynamic> _$ScheduledReminderModelToJson(
  _ScheduledReminderModel instance,
) => <String, dynamic>{
  'reminder_id': instance.reminderId,
  'audience': instance.audience,
  'scheduled_at': instance.scheduledAt,
  'status': instance.status,
  'skip_reason': instance.skipReason,
  'reminded_count': instance.remindedCount,
  'messages_used': instance.messagesUsed,
  'sent_at': instance.sentAt,
};
