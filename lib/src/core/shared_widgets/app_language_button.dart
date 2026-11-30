import 'package:flutter/material.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// White pill with the language icon and the current language's name; opens
/// the language picker.
class AppLanguageButton extends StatelessWidget {
  const AppLanguageButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  static const double _height = 36;
  static const double _radius = 18;
  static const double _iconSize = 16;
  static const EdgeInsets _padding = EdgeInsets.symmetric(horizontal: 14);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: _height,
        padding: _padding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(_radius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Assets.icons.langIc.svg(
              width: _iconSize,
              height: _iconSize,
              colorFilter: const ColorFilter.mode(
                AppColors.ink,
                BlendMode.srcIn,
              ),
            ),
            Text(
              label,
              style: AppTextStyle.outfitMedium14.copyWith(color: AppColors.ink),
            ),
          ],
        ),
      ),
    );
  }
}
