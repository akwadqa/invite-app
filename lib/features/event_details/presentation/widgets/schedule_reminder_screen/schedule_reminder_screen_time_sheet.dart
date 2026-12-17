import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_round_icon_button.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Bottom sheet to pick the reminder's time, only between [min] and [max]
/// (both on the same day). Returns the picked time or `null`.
class ScheduleReminderScreenTimeSheet extends StatefulWidget {
  const ScheduleReminderScreenTimeSheet({
    super.key,
    required this.initial,
    required this.min,
    required this.max,
  });

  final DateTime initial;
  final DateTime min;
  final DateTime max;

  static const double _radius = 32;
  static const double _handleWidth = 40;
  static const double _handleHeight = 5;
  static const double _handleRadius = 3;
  static const double _closeSize = 40;
  static const double _closeIconSize = 16;
  static const double _pickerHeight = 200;
  static const double _bottomInset = 30;
  static const EdgeInsets _padding = EdgeInsets.fromLTRB(20, 10, 20, 0);

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime? initial,
    required DateTime min,
    required DateTime max,
  }) {
    final start = initial ?? min;
    return showModalBottomSheet<DateTime>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlay,
      elevation: 0,
      builder: (_) => ScheduleReminderScreenTimeSheet(
        initial: start.isBefore(min)
            ? min
            : start.isAfter(max)
            ? max
            : start,
        min: min,
        max: max,
      ),
    );
  }

  @override
  State<ScheduleReminderScreenTimeSheet> createState() =>
      _ScheduleReminderScreenTimeSheetState();
}

class _ScheduleReminderScreenTimeSheetState
    extends State<ScheduleReminderScreenTimeSheet> {
  // Local to the open sheet until "Done" returns it.
  late DateTime _picked = widget.initial;

  @override
  Widget build(BuildContext context) {
    final bottomSafeArea = MediaQuery.paddingOf(context).bottom;
    final locale = context.locale.toString();

    return Container(
      width: double.infinity,
      padding: ScheduleReminderScreenTimeSheet._padding.copyWith(
        bottom: ScheduleReminderScreenTimeSheet._bottomInset + bottomSafeArea,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScheduleReminderScreenTimeSheet._radius),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Center(
            child: Container(
              width: ScheduleReminderScreenTimeSheet._handleWidth,
              height: ScheduleReminderScreenTimeSheet._handleHeight,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: AppColors.mistDark,
                borderRadius: BorderRadius.circular(
                  ScheduleReminderScreenTimeSheet._handleRadius,
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'schedule_time_title'.tr(),
                      style: AppTextStyle.outfitMedium20.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'schedule_time_range'.tr(
                        args: [
                          DateFormat.jm(locale).format(widget.min),
                          DateFormat.jm(locale).format(widget.max),
                        ],
                      ),
                      style: AppTextStyle.outfitRegular13.copyWith(
                        color: AppColors.inkLabel,
                      ),
                    ),
                  ],
                ),
              ),
              AppRoundIconButton(
                icon: Assets.icons.closeIc,
                size: ScheduleReminderScreenTimeSheet._closeSize,
                iconSize: ScheduleReminderScreenTimeSheet._closeIconSize,
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          SizedBox(
            height: ScheduleReminderScreenTimeSheet._pickerHeight,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              initialDateTime: widget.initial,
              minimumDate: widget.min,
              maximumDate: widget.max,
              onDateTimeChanged: (time) => setState(() => _picked = time),
            ),
          ),
          AppPrimaryButton(
            label: 'schedule_time_done'.tr(),
            icon: Assets.icons.checkIc,
            mirrorIconInRtl: false,
            onPressed: () => Navigator.of(context).pop(_picked),
          ),
        ],
      ),
    );
  }
}
