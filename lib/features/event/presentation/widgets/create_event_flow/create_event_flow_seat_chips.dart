import 'package:flutter/material.dart';
import 'package:invit/features/event/presentation/utils/create_event_flow_constants.dart';
import 'package:invit/features/event/presentation/utils/seats_choice.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Round seat chips (1 … 5+). The last one stands for "5 or more"; the
/// screen then asks for the exact number.
class CreateEventFlowSeatChips extends StatelessWidget {
  const CreateEventFlowSeatChips({
    super.key,
    required this.selected,
    required this.onSelected,
    this.color = AppColors.white,
  });

  /// The selected chip (see [SeatsChoice.optionFor]).
  final int selected;
  final ValueChanged<int> onSelected;

  /// Background of the chips that are not selected.
  final Color color;

  static const double _size = 38;

  @override
  Widget build(BuildContext context) {
    const options = CreateEventFlowConstants.seatOptions;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final seats in options)
          Material(
            color: seats == selected ? AppColors.primary : color,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => onSelected(seats),
              child: SizedBox.square(
                dimension: _size,
                child: Center(
                  child: Text(
                    SeatsChoice.isMoreOption(seats) ? '$seats+' : '$seats',
                    style: AppTextStyle.outfitMedium15.copyWith(
                      color: seats == selected
                          ? AppColors.white
                          : AppColors.ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
