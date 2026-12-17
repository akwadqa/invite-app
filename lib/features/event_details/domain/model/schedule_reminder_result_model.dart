import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule_reminder_result_model.freezed.dart';
part 'schedule_reminder_result_model.g.dart';

/// The reminder that was scheduled or updated, with what sending it would
/// cost right now. Nothing is charged until it goes out.
@freezed
abstract class ScheduleReminderResultModel with _$ScheduleReminderResultModel {
  const factory ScheduleReminderResultModel({
    @JsonKey(name: 'reminder_id') String? reminderId,
    @JsonKey(name: 'occasion_id') String? occasionId,
    String? audience,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    String? status,

    /// Guests in the audience now; the real count is taken at send time.
    @JsonKey(name: 'guests_count') int? guestsCount,

    /// `true` when the balance does not cover [needed] today.
    @JsonKey(name: 'balance_warning') bool? balanceWarning,
    int? needed,
    int? available,
  }) = _ScheduleReminderResultModel;

  factory ScheduleReminderResultModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleReminderResultModelFromJson(json);
}
