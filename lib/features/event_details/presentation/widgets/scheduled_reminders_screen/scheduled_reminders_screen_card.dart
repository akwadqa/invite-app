import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/features/event_details/domain/model/guest_report_model.dart';
import 'package:invit/features/event_details/domain/model/scheduled_reminder_model.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_audience.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/event_details/presentation/utils/scheduled_reminder_status.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// One scheduled reminder: when, its status, who gets it and how it went.
/// A reminder still `Scheduled` can be edited or cancelled.
class ScheduledRemindersScreenCard extends StatelessWidget {
  const ScheduledRemindersScreenCard({
    super.key,
    required this.reminder,
    required this.report,
    required this.onEdit,
    required this.onCancel,
  });

  final ScheduledReminderModel reminder;

  /// Today's replies, for how many guests a pending reminder will reach.
  final GuestReportModel report;
  final VoidCallback onEdit;
  final VoidCallback onCancel;

  static const double _radius = 18;
  static const double _borderWidth = 1.5;
  static const double _iconBoxSize = 40;
  static const double _iconBoxRadius = 12;
  static const double _iconSize = 19;
  static const double _dotSize = 7;
  static const double _lineHeight = 1.2;
  static const EdgeInsets _padding = EdgeInsets.all(14);

  /// The audience and the guests it reaches, or why it was not sent.
  String _detail(ScheduledReminderStatus? status, ReminderAudience audience) {
    final reason = ReminderSkipReason.of(reminder.skipReason);
    return switch (status) {
      ScheduledReminderStatus.sent => 'scheduled_sent_detail'.tr(
        args: [
          '${reminder.remindedCount ?? 0}',
          '${reminder.messagesUsed ?? 0}',
        ],
      ),
      ScheduledReminderStatus.skipped ||
      ScheduledReminderStatus.failed ||
      ScheduledReminderStatus.cancelled =>
        (reason?.messageKey ?? 'scheduled_skip_unknown').tr(),
      _ => 'details_guests_count'.tr(args: ['${audience.countIn(report)}']),
    };
  }

  @override
  Widget build(BuildContext context) {
    final status = ScheduledReminderStatus.of(reminder.status);
    final audience = ReminderAudience.of(reminder.audience);
    final at = ReminderTime.parse(reminder.scheduledAt);
    final locale = context.locale.toString();
    final isProblem =
        status == ScheduledReminderStatus.skipped ||
        status == ScheduledReminderStatus.failed;

    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.mistOutline, width: _borderWidth),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            spacing: 12,
            children: [
              Container(
                width: _iconBoxSize,
                height: _iconBoxSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.mistSoft,
                  borderRadius: BorderRadius.circular(_iconBoxRadius),
                ),
                child: Assets.icons.clockIc.svg(
                  width: _iconSize,
                  height: _iconSize,
                  colorFilter: const ColorFilter.mode(
                    AppColors.ink,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    if (at != null) ...[
                      Text(
                        DateFormat('EEEE, d MMM', locale).format(at),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.outfitSemiBold15.copyWith(
                          color: AppColors.ink,
                          height: _lineHeight,
                        ),
                      ),
                      Text(
                        DateFormat.jm(locale).format(at),
                        style: AppTextStyle.outfitRegular13.copyWith(
                          color: AppColors.inkLabel,
                          height: _lineHeight,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (status != null)
                _ScheduledRemindersScreenStatusChip(status: status),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Container(
                  width: _dotSize,
                  height: _dotSize,
                  decoration: BoxDecoration(
                    color: audience.dot,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: audience.labelKey.tr(),
                        style: AppTextStyle.outfitMedium13_5.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                      TextSpan(text: ' · ${_detail(status, audience)}'),
                    ],
                  ),
                  style: AppTextStyle.outfitRegular13_5.copyWith(
                    color: isProblem ? AppColors.dangerInk : AppColors.inkBody,
                  ),
                ),
              ),
            ],
          ),
          if (status == ScheduledReminderStatus.scheduled)
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: _ScheduledRemindersScreenAction(
                    icon: Assets.icons.pencilIc,
                    label: 'scheduled_edit'.tr(),
                    background: AppColors.mistLight,
                    foreground: AppColors.ink,
                    onTap: onEdit,
                  ),
                ),
                Expanded(
                  child: _ScheduledRemindersScreenAction(
                    icon: Assets.icons.closeIc,
                    label: 'scheduled_cancel'.tr(),
                    background: AppColors.dangerLight,
                    foreground: AppColors.dangerInk,
                    onTap: onCancel,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ScheduledRemindersScreenStatusChip extends StatelessWidget {
  const _ScheduledRemindersScreenStatusChip({required this.status});

  final ScheduledReminderStatus status;

  static const double _height = 26;
  static const double _dotSize = 7;
  static const EdgeInsets _padding = EdgeInsets.symmetric(horizontal: 10);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _height,
      padding: _padding,
      decoration: ShapeDecoration(
        color: status.background,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          Container(
            width: _dotSize,
            height: _dotSize,
            decoration: BoxDecoration(
              color: status.dot,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            status.labelKey.tr(),
            style: AppTextStyle.outfitMedium12.copyWith(
              color: status.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduledRemindersScreenAction extends StatelessWidget {
  const _ScheduledRemindersScreenAction({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final SvgGenImage icon;
  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  static const double _height = 38;
  static const double _iconSize = 15;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: _height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 6,
            children: [
              icon.svg(
                width: _iconSize,
                height: _iconSize,
                colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
              ),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.outfitMedium13_5.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
