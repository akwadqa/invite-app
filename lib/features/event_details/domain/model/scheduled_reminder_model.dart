import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheduled_reminder_model.freezed.dart';
part 'scheduled_reminder_model.g.dart';

/// One reminder of an event, sent automatically at [scheduledAt]
/// (`event_details.scheduled_reminders[]`). Times are Qatar local time.
@freezed
abstract class ScheduledReminderModel with _$ScheduledReminderModel {
  const factory ScheduledReminderModel({
    @JsonKey(name: 'reminder_id') String? reminderId,
    String? audience,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    String? status,
    @JsonKey(name: 'skip_reason') String? skipReason,
    @JsonKey(name: 'reminded_count') int? remindedCount,
    @JsonKey(name: 'messages_used') int? messagesUsed,
    @JsonKey(name: 'sent_at') String? sentAt,
  }) = _ScheduledReminderModel;

  factory ScheduledReminderModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduledReminderModelFromJson(json);
}
