import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/presentation/controller/contacts_controller/contacts_controller.dart';
import 'package:invit/features/event/presentation/controller/contacts_controller/contacts_state.dart';
import 'package:invit/features/event/presentation/utils/create_event_flow_constants.dart';
import 'package:invit/features/event/presentation/utils/guest_phone_number.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_initials_avatar.dart';
import 'package:invit/src/core/shared_widgets/app_round_icon_button.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// One guest row: initials, name, number, a seats stepper and, for guests
/// who were not invited yet, a remove button.
class UpdateGuestListScreenTile extends ConsumerWidget {
  const UpdateGuestListScreenTile({
    super.key,
    required this.guest,
    required this.occasionId,
  });

  final SelectedContact guest;
  final String occasionId;

  static const double _height = 68;
  static const double _iconSize = 14;
  static const double _removeSize = 32;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(
      contactsControllerProvider(occasionId).notifier,
    );
    final name = guest.contact.displayName;
    final number = guest.contact.phones.firstOrNull?.number ?? '';
    final phone = GuestPhoneNumber(dialCode: guest.code ?? '', number: number);

    return Container(
      height: _height,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.mistDivider)),
      ),
      child: Row(
        spacing: 12,
        children: [
          AppInitialsAvatar(name: name),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.outfitMedium15_5.copyWith(
                    color: AppColors.ink,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: phone.display,
                    children: [
                      if (guest.isInvited)
                        TextSpan(
                          text: '  ·  ${'guest_list_invited'.tr()}',
                          style: AppTextStyle.outfitMedium12_5.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.outfitRegular13.copyWith(
                    color: AppColors.inkLabel,
                  ),
                ),
              ],
            ),
          ),
          _UpdateGuestListScreenSeats(
            seats: guest.count,
            onChanged: (seats) => controller.setSeats(guest.id, seats),
          ),
          if (!guest.isInvited)
            AppRoundIconButton(
              icon: Assets.icons.closeIc,
              size: _removeSize,
              iconSize: _iconSize,
              backgroundColor: AppColors.mistLight,
              iconColor: AppColors.dangerInk,
              onTap: () => controller.removeGuest(guest.id),
            ),
        ],
      ),
    );
  }
}

/// `−  2  +` in a soft pill.
class _UpdateGuestListScreenSeats extends StatelessWidget {
  const _UpdateGuestListScreenSeats({
    required this.seats,
    required this.onChanged,
  });

  final int seats;
  final ValueChanged<int> onChanged;

  static const double _buttonSize = 30;
  static const double _countWidth = 22;

  @override
  Widget build(BuildContext context) {
    final canDecrease = seats > CreateEventFlowConstants.defaultSeats;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: const ShapeDecoration(
        color: AppColors.mistLight,
        shape: StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _UpdateGuestListScreenSeatsButton(
            label: '−',
            size: _buttonSize,
            onTap: canDecrease ? () => onChanged(seats - 1) : null,
          ),
          SizedBox(
            width: _countWidth,
            child: Text(
              '$seats',
              textAlign: TextAlign.center,
              style: AppTextStyle.outfitMedium14.copyWith(color: AppColors.ink),
            ),
          ),
          _UpdateGuestListScreenSeatsButton(
            label: '+',
            size: _buttonSize,
            onTap: () => onChanged(seats + 1),
          ),
        ],
      ),
    );
  }
}

class _UpdateGuestListScreenSeatsButton extends StatelessWidget {
  const _UpdateGuestListScreenSeatsButton({
    required this.label,
    required this.size,
    required this.onTap,
  });

  final String label;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox.square(
          dimension: size,
          child: Center(
            child: Text(
              label,
              style: AppTextStyle.outfitMedium16.copyWith(
                color: onTap == null ? AppColors.inkLabel : AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
