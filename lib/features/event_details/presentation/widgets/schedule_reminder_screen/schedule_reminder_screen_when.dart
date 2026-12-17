import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/presentation/widgets/create_event_details_screen/create_event_details_screen_pickers.dart';
import 'package:invit/features/event_details/presentation/controller/schedule_reminder_controller.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/event_details/presentation/utils/schedule_reminder_screen_args.dart';
import 'package:invit/features/event_details/presentation/widgets/schedule_reminder_screen/schedule_reminder_screen_time_sheet.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/core/utils/functions/helper_methods.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Date and time of the reminder, between now and the event start, with
/// the allowed range or what is wrong with the picked time under them.
class ScheduleReminderScreenWhen extends ConsumerWidget {
  const ScheduleReminderScreenWhen({
    super.key,
    required this.args,
    required this.eventStart,
  });

  final ScheduleReminderScreenArgs args;

  /// When the event starts (Qatar time); `null` when unknown.
  final DateTime? eventStart;

  /// Without a known event date the calendar still needs an end.
  static const int _fallbackYears = 1;
  static const double _hintGap = 8;
  static const EdgeInsets _hintPadding = EdgeInsets.symmetric(horizontal: 8);

  ScheduleReminderControllerProvider get _provider =>
      scheduleReminderControllerProvider(args.occasionId, args.reminder);

  static DateTime _dayOf(DateTime time) =>
      DateTime(time.year, time.month, time.day);

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    dismissKeyboard();
    final now = ReminderTime.now();
    final first = _dayOf(now);
    final start = eventStart;
    final last = start == null
        ? DateTime(now.year + _fallbackYears, now.month, now.day)
        : _dayOf(start);
    if (last.isBefore(first)) return;
    final current = ref.read(_provider).date;
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null || current.isBefore(first)
          ? first
          : current.isAfter(last)
          ? last
          : current,
      firstDate: first,
      lastDate: last,
    );
    if (picked == null || !context.mounted) return;
    ref.read(_provider.notifier).updateDate(picked);
  }

  /// Opens the time sheet limited to the times left on the picked day; picks
  /// the day first when there is none yet.
  Future<void> _pickTime(BuildContext context, WidgetRef ref) async {
    dismissKeyboard();
    if (ref.read(_provider).date == null) {
      await _pickDate(context, ref);
      if (!context.mounted || ref.read(_provider).date == null) return;
    }
    final state = ref.read(_provider);
    final bounds = state.timeBounds(start: eventStart, now: ReminderTime.now());
    if (bounds == null) {
      AppToast.infoToast('schedule_no_time_left'.tr());
      return;
    }
    final picked = await ScheduleReminderScreenTimeSheet.show(
      context,
      initial: state.scheduledAt,
      min: bounds.min,
      max: bounds.max,
    );
    if (picked == null || !context.mounted) return;
    ref.read(_provider.notifier).updateTime(TimeOfDay.fromDateTime(picked));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(_provider.select((state) => state.date));
    final time = ref.watch(_provider.select((state) => state.time));
    final error = ref.watch(
      _provider.select(
        (state) => state.timeError(start: eventStart, now: ReminderTime.now()),
      ),
    );
    final locale = context.locale.toString();
    final start = eventStart;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _hintGap,
      children: [
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: CreateEventDetailsScreenPickerField(
                icon: Assets.icons.calendarIc,
                value: date == null
                    ? null
                    : DateFormat('EEE, d MMM yyyy', locale).format(date),
                hint: 'create_details_pick_date'.tr(),
                onTap: () => _pickDate(context, ref),
              ),
            ),
            Expanded(
              child: CreateEventDetailsScreenPickerField(
                icon: Assets.icons.clockIc,
                value: time == null
                    ? null
                    : DateFormat.jm(
                        locale,
                      ).format(DateTime(0, 1, 1, time.hour, time.minute)),
                hint: 'create_details_pick_time'.tr(),
                onTap: () => _pickTime(context, ref),
              ),
            ),
          ],
        ),
        if (error != null)
          _ScheduleReminderScreenWhenHint(
            text: error.messageKey.tr(),
            color: AppColors.dangerInk,
          )
        else if (start != null)
          _ScheduleReminderScreenWhenHint(
            text: 'schedule_when_hint'.tr(
              args: [
                '${DateFormat('EEE, d MMM', locale).format(start)} · '
                    '${DateFormat.jm(locale).format(start)}',
              ],
            ),
            color: AppColors.inkLabel,
          ),
      ],
    );
  }
}

class _ScheduleReminderScreenWhenHint extends StatelessWidget {
  const _ScheduleReminderScreenWhenHint({
    required this.text,
    required this.color,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ScheduleReminderScreenWhen._hintPadding,
      child: Text(
        text,
        style: AppTextStyle.outfitRegular12_5.copyWith(color: color),
      ),
    );
  }
}
