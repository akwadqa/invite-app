import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_input_direction_builder.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// "Name or mobile number" field with the focused ink border.
class FindGuestScreenSearchField extends StatelessWidget {
  const FindGuestScreenSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  static const double _height = 54;
  static const double _radius = 18;
  static const double _borderWidth = 1.5;
  static const double _iconSize = 20;
  static const EdgeInsets _padding = EdgeInsets.symmetric(horizontal: 14);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _height,
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.primary, width: _borderWidth),
      ),
      child: Row(
        spacing: 10,
        children: [
          Assets.icons.searchIc.svg(
            width: _iconSize,
            height: _iconSize,
            colorFilter: const ColorFilter.mode(AppColors.ink, BlendMode.srcIn),
          ),
          Expanded(
            child: AppInputDirectionBuilder(
              controller: controller,
              builder: (context, textDirection, textAlign) => TextField(
                controller: controller,
                textDirection: textDirection,
                textAlign: textAlign,
                onChanged: onChanged,
                autofocus: true,
                textInputAction: TextInputAction.search,
                cursorColor: AppColors.primary,
                style: AppTextStyle.outfitRegular16.copyWith(
                  color: AppColors.ink,
                  height: null,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  hintText: 'find_guest_search_hint'.tr(),
                  hintStyle: AppTextStyle.outfitRegular16.copyWith(
                    color: AppColors.grey600,
                    height: null,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
