import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Ring that empties as the wait runs out, with the seconds left inside and
/// "We'll take you to your event in a moment" next to it.
class CreateEventSendingScreenCountdown extends StatelessWidget {
  const CreateEventSendingScreenCountdown({
    super.key,
    required this.secondsLeft,
    required this.totalSeconds,
  });

  final int secondsLeft;
  final int totalSeconds;

  static const double _size = 56;
  static const double _stroke = 4;
  static const Duration _tick = Duration(seconds: 1);
  static const EdgeInsets _padding = EdgeInsets.all(14);

  @override
  Widget build(BuildContext context) {
    final progress = totalSeconds <= 0 ? 0.0 : secondsLeft / totalSeconds;
    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.mistOutline),
      ),
      child: Row(
        spacing: 14,
        children: [
          SizedBox.square(
            dimension: _size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: progress),
                    duration: _tick,
                    builder: (context, value, _) => CircularProgressIndicator(
                      value: value,
                      strokeWidth: _stroke,
                      color: AppColors.primary,
                      backgroundColor: AppColors.mist,
                    ),
                  ),
                ),
                Text(
                  '$secondsLeft',
                  style: AppTextStyle.outfitSemiBold18.copyWith(
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              'create_sending_redirect'.tr(),
              style: AppTextStyle.outfitRegular14.copyWith(
                color: AppColors.inkBody,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
