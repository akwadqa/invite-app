import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// "Arriving now" row: a caption and − / count / + buttons kept between [min]
/// and [max]. Tapping a button at its limit does nothing.
class ScanSeatsStepper extends StatelessWidget {
  const ScanSeatsStepper({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.caption,
    required this.onChanged,
  });

  final int value;
  final int min;
  final int max;

  /// Second line, e.g. "of 5 confirmed seats".
  final String caption;

  /// `null` shows the buttons without letting them change the value.
  final ValueChanged<int>? onChanged;

  static const double _height = 60;
  static const double _radius = 18;
  static const double _buttonSize = 44;
  static const double _borderWidth = 1.5;
  static const double _countWidth = 28;
  static const EdgeInsetsDirectional _padding = EdgeInsetsDirectional.fromSTEB(
    16,
    0,
    8,
    0,
  );

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    final canDecrease = change != null && value > min;
    final canIncrease = change != null && value < max;
    return Container(
      height: _height,
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.mistLight,
        borderRadius: BorderRadius.circular(_radius),
      ),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'scan_arriving_now'.tr(),
                  style: AppTextStyle.outfitMedium15.copyWith(
                    color: AppColors.ink,
                    height: 1.2,
                  ),
                ),
                Text(
                  caption,
                  style: AppTextStyle.outfitRegular12_5.copyWith(
                    color: AppColors.inkLabel,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          _ScanSeatsStepperButton(
            label: '−',
            semantics: 'scan_fewer'.tr(),
            size: _buttonSize,
            background: AppColors.white,
            foreground: canDecrease ? AppColors.primary : AppColors.inkMuted,
            borderWidth: _borderWidth,
            onTap: canDecrease ? () => change(value - 1) : null,
          ),
          SizedBox(
            width: _countWidth,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: AppTextStyle.outfitSemiBold20.copyWith(
                color: AppColors.ink,
              ),
            ),
          ),
          _ScanSeatsStepperButton(
            label: '+',
            semantics: 'scan_more'.tr(),
            size: _buttonSize,
            background: canIncrease ? AppColors.primary : AppColors.mistBorder,
            foreground: canIncrease ? AppColors.white : AppColors.inkMuted,
            onTap: canIncrease ? () => change(value + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _ScanSeatsStepperButton extends StatelessWidget {
  const _ScanSeatsStepperButton({
    required this.label,
    required this.semantics,
    required this.size,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.borderWidth,
  });

  final String label;
  final String semantics;
  final double size;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    final width = borderWidth;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semantics,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: width == null
                ? null
                : Border.all(color: AppColors.mistDark, width: width),
          ),
          child: Text(
            label,
            style: AppTextStyle.outfitMedium22.copyWith(
              color: foreground,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
