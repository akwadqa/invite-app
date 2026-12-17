import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Light banner explaining that reminders go out by themselves and are
/// charged only when sent.
class ScheduledRemindersScreenIntro extends StatelessWidget {
  const ScheduledRemindersScreenIntro({super.key});

  static const double _radius = 18;
  static const double _iconSize = 18;
  static const EdgeInsets _padding = EdgeInsets.all(14);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.accentSurface,
        borderRadius: BorderRadius.circular(_radius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Assets.icons.bellIc.svg(
            width: _iconSize,
            height: _iconSize,
            colorFilter: const ColorFilter.mode(
              AppColors.accentInk,
              BlendMode.srcIn,
            ),
          ),
          Expanded(
            child: Text(
              'scheduled_intro'.tr(),
              style: AppTextStyle.outfitRegular13_5.copyWith(
                color: AppColors.accentInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
