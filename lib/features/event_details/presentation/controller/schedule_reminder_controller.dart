import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invit/features/event_details/data/repositories/event_details_repository.dart';
import 'package:invit/features/event_details/domain/model/schedule_reminder_result_model.dart';
import 'package:invit/features/event_details/domain/model/scheduled_reminder_model.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_audience.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/home/presentation/controller/home_controller.dart';
import 'package:invit/features/home/presentation/utils/home_event_format.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'schedule_reminder_controller.freezed.dart';
part 'schedule_reminder_controller.g.dart';

/// Why the picked time cannot be used.
enum ScheduleReminderTimeError {
  past('schedule_error_past'),
  afterEvent('schedule_error_after_event');

  const ScheduleReminderTimeError(this.messageKey);

  final String messageKey;
}

@freezed
abstract class ScheduleReminderState with _$ScheduleReminderState {
  const factory ScheduleReminderState({
    @Default(ReminderAudience.noReply) ReminderAudience audience,

    /// The picked day (Qatar time); `null` until picked.
    DateTime? date,

    /// The picked time of [date]; `null` until picked.
    TimeOfDay? time,

    /// Schedules or updates the reminder.
    @Default(AsyncData(null))
    AsyncValue<ScheduleReminderResultModel?> submit,
  }) = _ScheduleReminderState;

  const ScheduleReminderState._();

  /// The picked day and time, once both are picked.
  DateTime? get scheduledAt {
    final date = this.date;
    final time = this.time;
    if (date == null || time == null) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  /// The times that can be picked on [date]: after [now] when it is today,
  /// and before the event [start] when it is the event day. `null` before a
  /// date is picked or when no time of that day is left.
  ({DateTime min, DateTime max})? timeBounds({
    required DateTime? start,
    required DateTime now,
  }) {
    final date = this.date;
    if (date == null) return null;
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(_day - _minute);
    // The first whole minute after now, so the time is still in the future.
    final nextMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    ).add(_minute);
    final min = nextMinute.isAfter(dayStart) ? nextMinute : dayStart;
    final beforeStart = start?.subtract(_minute);
    final max = beforeStart != null && beforeStart.isBefore(dayEnd)
        ? beforeStart
        : dayEnd;
    return min.isAfter(max) ? null : (min: min, max: max);
  }

  static const Duration _day = Duration(days: 1);
  static const Duration _minute = Duration(minutes: 1);

  /// A reminder must go out after [now] and before the event [start].
  /// `null` when the time is fine or not picked yet.
  ScheduleReminderTimeError? timeError({
    required DateTime? start,
    required DateTime now,
  }) {
    final scheduledAt = this.scheduledAt;
    if (scheduledAt == null) return null;
    if (!scheduledAt.isAfter(now)) return ScheduleReminderTimeError.past;
    if (start != null && !scheduledAt.isBefore(start)) {
      return ScheduleReminderTimeError.afterEvent;
    }
    return null;
  }
}

/// The "Schedule a reminder" form: who gets it and when. Edits [editing]
/// when given, else schedules a new reminder.
@riverpod
class ScheduleReminderController extends _$ScheduleReminderController {
  @override
  ScheduleReminderState build(
    String occasionId,
    ScheduledReminderModel? editing,
  ) {
    final at = ReminderTime.parse(editing?.scheduledAt);
    return ScheduleReminderState(
      audience: ReminderAudience.of(editing?.audience),
      date: at == null ? null : DateTime(at.year, at.month, at.day),
      time: at == null ? null : TimeOfDay.fromDateTime(at),
    );
  }

  void selectAudience(ReminderAudience audience) =>
      state = state.copyWith(audience: audience);

  /// Picks the day; a time already picked is dropped when it is not
  /// allowed on the new day.
  void updateDate(DateTime date) {
    final next = state.copyWith(date: date);
    final error = next.timeError(start: eventStart(), now: ReminderTime.now());
    state = error == null ? next : next.copyWith(time: null);
  }

  void updateTime(TimeOfDay time) => state = state.copyWith(time: time);

  /// When the event starts, `null` while it is not loaded.
  DateTime? eventStart() {
    final event = ref
        .read(eventDetailsControllerProvider(ocassionId: occasionId))
        .value;
    return event == null ? null : HomeEventFormat.dateOf(event);
  }

  /// Schedules or updates the reminder; `state.submit` reports the result.
  /// Returns why the picked time can no longer be used (it may have passed
  /// while the screen was open), in which case nothing is sent.
  Future<ScheduleReminderTimeError?> submit() async {
    if (state.submit.isLoading) return null;
    final scheduledAt = state.scheduledAt;
    if (scheduledAt == null) return null;
    final error = state.timeError(
      start: eventStart(),
      now: ReminderTime.now(),
    );
    if (error != null) return error;

    final repository = ref.read(eventDetailsRepositoryProvider);
    final reminderId = editing?.reminderId;
    final audience = state.audience.apiValue;
    final at = ReminderTime.toApi(scheduledAt);
    state = state.copyWith(submit: const AsyncLoading());
    try {
      final result = reminderId == null
          ? await repository.scheduleReminder(
              occasionId,
              scheduledAt: at,
              audience: audience,
            )
          : await repository.updateScheduledReminder(
              reminderId,
              scheduledAt: at,
              audience: audience,
            );
      if (!ref.mounted) return null;
      ref.read(homeControllerProvider.notifier).refresh();
      // The reminders list comes from the event: settle only once it is
      // reloaded, so the screen we return to already shows the change.
      // refresh never throws; a failed reload keeps the shown data.
      await ref
          .read(eventDetailsControllerProvider(ocassionId: occasionId).notifier)
          .refresh();
      if (!ref.mounted) return null;
      state = state.copyWith(submit: AsyncData(result));
    } catch (error, stackTrace) {
      if (!ref.mounted) return null;
      state = state.copyWith(submit: AsyncError(error, stackTrace));
    }
    return null;
  }
}
