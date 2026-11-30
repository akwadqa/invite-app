import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/domain/model/event_model/event_model.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_sheet.dart';
import 'package:invit/features/scan/presentation/controller/find_guest_controller.dart';
import 'package:invit/features/scan/presentation/utils/guest_check_in_seats.dart';
import 'package:invit/features/scan/presentation/widgets/shared/scan_seats_stepper.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/core/utils/functions/async_action_listener.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Checks a guest in by hand: how many of the party arrive now (1 … the seats
/// not checked in yet), then confirm.
class FindGuestScreenCheckInSheet extends ConsumerStatefulWidget {
  const FindGuestScreenCheckInSheet({
    super.key,
    required this.occasionId,
    required this.guest,
  });

  final String occasionId;
  final GuestModel guest;

  static Future<void> show(
    BuildContext context, {
    required String occasionId,
    required GuestModel guest,
  }) => CreateEventFlowSheet.show(
    context,
    FindGuestScreenCheckInSheet(occasionId: occasionId, guest: guest),
  );

  @override
  ConsumerState<FindGuestScreenCheckInSheet> createState() =>
      _FindGuestScreenCheckInSheetState();
}

class _FindGuestScreenCheckInSheetState
    extends ConsumerState<FindGuestScreenCheckInSheet> {
  int _seats = GuestCheckInSeats.min;

  int get _remaining => GuestCheckInSeats.remainingOf(widget.guest);

  void _confirm() {
    final inviteeId = widget.guest.inviteeId;
    if (inviteeId == null || inviteeId.isEmpty) return;
    ref
        .read(findGuestControllerProvider(widget.occasionId).notifier)
        .checkIn(inviteeId: inviteeId, seats: _seats);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      findGuestControllerProvider(
        widget.occasionId,
      ).select((state) => state.checkIn),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) {
          if (result.hasError) {
            AppToast.errorToast(result.error.toString());
            return;
          }
          if (result.value == null) return;
          AppToast.doneToast(
            'find_guest_checked_in'.tr(
              namedArgs: {'name': widget.guest.fullName ?? ''},
            ),
          );
          Navigator.of(context).pop();
        },
      ),
    );

    final guest = widget.guest;
    final party = GuestCheckInSeats.partyOf(guest);
    final arrived = GuestCheckInSeats.arrivedOf(guest);
    final remaining = _remaining;

    return CreateEventFlowSheet(
      children: [
        Text(
          guest.fullName ?? '',
          style: AppTextStyle.outfitMedium20.copyWith(color: AppColors.ink),
        ),
        if (arrived > 0)
          Text(
            'find_guest_arrived_of'.tr(args: ['$arrived', '$party']),
            style: AppTextStyle.outfitRegular14.copyWith(
              color: AppColors.inkBody,
            ),
          ),
        ScanSeatsStepper(
          value: _seats,
          min: GuestCheckInSeats.min,
          max: remaining,
          caption: 'find_guest_seats_left'.tr(args: ['$remaining']),
          onChanged: (seats) => setState(() => _seats = seats),
        ),
        AppPrimaryButton(
          label: 'find_guest_check_in'.tr(),
          icon: Assets.icons.checkIc,
          mirrorIconInRtl: false,
          onPressed: _confirm,
        ),
      ],
    );
  }
}
