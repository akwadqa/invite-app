import 'package:invit/features/event_details/domain/model/scheduled_reminder_model.dart';

/// Route extra of the "Schedule a reminder" screen.
class ScheduleReminderScreenArgs {
  const ScheduleReminderScreenArgs({required this.occasionId, this.reminder});

  final String occasionId;

  /// The reminder being edited; `null` to schedule a new one.
  final ScheduledReminderModel? reminder;

  bool get isEditing => reminder != null;

  /// Accepts these args or a bare occasion id.
  factory ScheduleReminderScreenArgs.from(Object? extra) =>
      extra is ScheduleReminderScreenArgs
      ? extra
      : ScheduleReminderScreenArgs(occasionId: '$extra');
}
