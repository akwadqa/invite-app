// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_reminder_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduleReminderResultModel _$ScheduleReminderResultModelFromJson(
  Map<String, dynamic> json,
) => _ScheduleReminderResultModel(
  reminderId: json['reminder_id'] as String?,
  occasionId: json['occasion_id'] as String?,
  audience: json['audience'] as String?,
  scheduledAt: json['scheduled_at'] as String?,
  status: json['status'] as String?,
  guestsCount: (json['guests_count'] as num?)?.toInt(),
  balanceWarning: json['balance_warning'] as bool?,
  needed: (json['needed'] as num?)?.toInt(),
  available: (json['available'] as num?)?.toInt(),
);

Map<String, dynamic> _$ScheduleReminderResultModelToJson(
  _ScheduleReminderResultModel instance,
) => <String, dynamic>{
  'reminder_id': instance.reminderId,
  'occasion_id': instance.occasionId,
  'audience': instance.audience,
  'scheduled_at': instance.scheduledAt,
  'status': instance.status,
  'guests_count': instance.guestsCount,
  'balance_warning': instance.balanceWarning,
  'needed': instance.needed,
  'available': instance.available,
};
