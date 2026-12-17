import 'package:flutter/material.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Outlined card shown instead of an empty list: a round icon, a title and
/// a hint.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.hint,
  });

  final SvgGenImage icon;
  final String title;
  final String hint;

  static const double _radius = 18;
  static const double _borderWidth = 1.5;
  static const double _iconBoxSize = 52;
  static const double _iconSize = 24;
  static const EdgeInsets _padding = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 28,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.mistOutline, width: _borderWidth),
      ),
      child: Column(
        spacing: 8,
        children: [
          Container(
            width: _iconBoxSize,
            height: _iconBoxSize,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.mistSoft,
              shape: BoxShape.circle,
            ),
            child: icon.svg(
              width: _iconSize,
              height: _iconSize,
              colorFilter: const ColorFilter.mode(
                AppColors.inkLabel,
                BlendMode.srcIn,
              ),
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.outfitSemiBold16.copyWith(color: AppColors.ink),
          ),
          Text(
            hint,
            textAlign: TextAlign.center,
            style: AppTextStyle.outfitRegular13.copyWith(
              color: AppColors.inkLabel,
            ),
          ),
        ],
      ),
    );
  }
}
