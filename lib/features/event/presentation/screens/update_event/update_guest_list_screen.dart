import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:invit/features/event/presentation/controller/contacts_controller/contacts_controller.dart';
import 'package:invit/features/event/presentation/controller/contacts_controller/contacts_state.dart';
import 'package:invit/features/event/presentation/utils/event_status.dart';
import 'package:invit/features/event/presentation/widgets/create_event_quick_add_screen/create_event_quick_add_screen_form.dart';
import 'package:invit/features/event/presentation/widgets/update_guest_list_screen/update_guest_list_screen_tile.dart';
import 'package:invit/features/event_details/domain/exceptions/not_enough_messages_exception.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/guest/domain/model/update_guest_list_response/update_guest_list_response.dart';
import 'package:invit/features/payment/presentation/utils/offer_recharge.dart';
import 'package:invit/features/payment/presentation/utils/recharge_request.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/application/router/app_routes.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_round_icon_button.dart';
import 'package:invit/src/core/shared_widgets/app_screen_header.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/core/utils/functions/async_action_listener.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// The guest list of an existing event: add guests, change seats and save.
/// On a confirmed event saving also invites the new guests.
class UpdateGuestListScreen extends ConsumerWidget {
  const UpdateGuestListScreen({super.key, required this.occasionId});

  final String occasionId;

  static const EdgeInsets _listPadding = EdgeInsets.fromLTRB(20, 8, 20, 16);
  static const EdgeInsets _buttonPadding = EdgeInsets.fromLTRB(24, 8, 24, 36);
  static const double _formGap = 18;

  void _onSaved(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<UpdateGuestListResponse> result,
  ) {
    final error = result.error;
    if (error is NotEnoughMessagesException) {
      _offerRecharge(context, ref, error);
      return;
    }
    if (result.hasError) {
      AppToast.errorToast(error.toString());
      return;
    }
    final data = result.value;
    if (data == null) return;
    if (data.messagesUsed > 0) {
      final left = data.messagesLeft;
      AppToast.doneToast(
        left == null
            ? 'guest_list_invites_sent_short'.tr(args: ['${data.addedCount}'])
            : 'guest_list_invites_sent'.tr(
                args: ['${data.addedCount}', '$left'],
              ),
      );
    }
    ref.invalidate(eventDetailsControllerProvider(ocassionId: occasionId));
    context.goNamed(AppRoutes.eventDetails, extra: data.occasionId);
  }

  /// Shown when the balance cannot cover the invitations of the new guests.
  void _offerRecharge(
    BuildContext context,
    WidgetRef ref,
    NotEnoughMessagesException error,
  ) {
    final needed = error.details.needed ?? 0;
    final balance = error.details.available ?? 0;
    offerRecharge(
      context,
      ref,
      message: 'low_balance_new_guests'.tr(args: ['$needed', '$balance']),
      balance: balance,
      request: RechargeRequest(needed: needed, eventId: occasionId),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = contactsControllerProvider(occasionId);
    ref.listen(
      provider.select((state) => state.value?.updateGuestListRespone),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) => _onSaved(context, ref, result),
      ),
    );
    final guests = ref.watch(
      provider.select(
        (state) => state.value?.selectedContacts ?? const <SelectedContact>[],
      ),
    );
    final isConfirmed = ref.watch(
      eventDetailsControllerProvider(
        ocassionId: occasionId,
      ).select((event) => event.value?.isConfirmed ?? false),
    );
    final seats = guests.fold(0, (sum, guest) => sum + guest.count);

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          AppScreenHeader(
            title: 'guest_list'.tr(),
            subtitle: 'guests_summary'.tr(args: ['${guests.length}', '$seats']),
            trailing: AppRoundIconButton(
              icon: Assets.icons.contactsIc,
              onTap: () => context.pushNamed(
                AppRoutes.contactListScreen,
                extra: occasionId,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: _listPadding,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                CreateEventQuickAddScreenForm(
                  onAdd: ref.read(provider.notifier).addGuest,
                ),
                const SizedBox(height: _formGap),
                if (guests.isEmpty)
                  Text(
                    'create_guests_empty'.tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.outfitRegular14.copyWith(
                      color: AppColors.inkLabel,
                    ),
                  ),
                for (final guest in guests)
                  UpdateGuestListScreenTile(
                    key: ValueKey(guest.id),
                    guest: guest,
                    occasionId: occasionId,
                  ),
              ],
            ),
          ),
          Padding(
            padding: _buttonPadding,
            child: AppPrimaryButton(
              label: isConfirmed ? 'guest_list_save_send'.tr() : 'save'.tr(),
              subtitle: isConfirmed ? 'guest_list_send_hint'.tr() : null,
              icon: isConfirmed ? Assets.icons.sendIc : null,
              onPressed: () => ref
                  .read(provider.notifier)
                  .updateGuestList(occasionId: occasionId),
            ),
          ),
        ],
      ),
    );
  }
}
