import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/presentation/controller/map_controller/map_state.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// The result of a Google Maps link pasted in the search: a loader while the
/// link is read, then the place to tap, or why it could not be read.
class SelectLocationScreenPastedPlace extends StatelessWidget {
  const SelectLocationScreenPastedPlace({
    super.key,
    required this.place,
    required this.onSelect,
  });

  final AsyncValue<PastedPlace?> place;
  final VoidCallback onSelect;

  static const double _iconBoxSize = 32;
  static const double _iconSize = 16;
  static const double _loaderSize = 16;
  static const double _loaderStroke = 2;
  static const EdgeInsets _padding = EdgeInsets.all(12);

  @override
  Widget build(BuildContext context) {
    return switch (place) {
      AsyncData(:final value?) => InkWell(
        onTap: onSelect,
        child: _row(
          icon: Assets.icons.mapPinIc.svg(
            width: _iconSize,
            height: _iconSize,
            colorFilter: const ColorFilter.mode(AppColors.ink, BlendMode.srcIn),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                value.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.outfitRegular14.copyWith(
                  color: AppColors.ink,
                ),
              ),
              Text(
                '${value.latLng.latitude.toStringAsFixed(6)}, '
                '${value.latLng.longitude.toStringAsFixed(6)}',
                textDirection: TextDirection.ltr,
                style: AppTextStyle.outfitRegular12.copyWith(
                  color: AppColors.grey600,
                ),
              ),
            ],
          ),
        ),
      ),
      AsyncError() => _row(
        icon: Assets.icons.externalLinkIc.svg(
          width: _iconSize,
          height: _iconSize,
          colorFilter: const ColorFilter.mode(
            AppColors.danger,
            BlendMode.srcIn,
          ),
        ),
        child: _message('select_location_link_error'.tr()),
      ),
      AsyncLoading() => _row(
        icon: const SizedBox.square(
          dimension: _loaderSize,
          child: CircularProgressIndicator(
            strokeWidth: _loaderStroke,
            color: AppColors.primary,
          ),
        ),
        child: _message('select_location_link_loading'.tr()),
      ),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _row({required Widget icon, required Widget child}) {
    return Padding(
      padding: _padding,
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: _iconBoxSize,
            height: _iconBoxSize,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.mistSoft,
              shape: BoxShape.circle,
            ),
            child: icon,
          ),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _message(String text) => Text(
    text,
    style: AppTextStyle.outfitRegular14.copyWith(color: AppColors.inkLabel),
  );
}
