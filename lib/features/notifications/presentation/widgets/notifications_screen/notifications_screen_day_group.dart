import 'package:flutter/material.dart';
import 'package:invit/features/notifications/presentation/utils/notifications_day.dart';
import 'package:invit/features/notifications/presentation/widgets/notifications_screen/notifications_screen_row.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Uppercase day label above a bordered card with that day's notifications,
/// like the profile sections.
class NotificationsScreenDayGroup extends StatelessWidget {
  const NotificationsScreenDayGroup({super.key, required this.group});

  final NotificationsDayGroup group;

  static const double _radius = 22;
  static const double _innerRadius = 20.5;
  static const double _borderWidth = 1.5;
  static const double _labelLetterSpacing = 1;

  @override
  Widget build(BuildContext context) {
    final items = group.items;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 8),
          child: Text(
            NotificationsDay.label(context, group.day).toUpperCase(),
            style: AppTextStyle.outfitMedium12_5.copyWith(
              letterSpacing: _labelLetterSpacing,
              color: AppColors.inkLabel,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(
              color: AppColors.mistOutline,
              width: _borderWidth,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_innerRadius),
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  NotificationsScreenRow(
                    notification: items[i],
                    showDivider: i < items.length - 1,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
