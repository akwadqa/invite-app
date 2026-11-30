import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/presentation/controller/create_event_flow/create_event_flow_controller.dart';
import 'package:invit/features/event/presentation/controller/create_event_flow/create_event_flow_state.dart';
import 'package:invit/features/event/presentation/utils/create_event_flow_constants.dart';
import 'package:invit/features/event/presentation/utils/seats_choice.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_field.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_seat_chips.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_sheet.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Sheet to change an added guest's name, number and seats.
class CreateEventGuestsScreenEditSheet extends ConsumerStatefulWidget {
  const CreateEventGuestsScreenEditSheet({super.key, required this.guest});

  final EventGuestDraft guest;

  static Future<void> show(
    BuildContext context, {
    required EventGuestDraft guest,
  }) => CreateEventFlowSheet.show(
    context,
    CreateEventGuestsScreenEditSheet(guest: guest),
  );

  @override
  ConsumerState<CreateEventGuestsScreenEditSheet> createState() =>
      _CreateEventGuestsScreenEditSheetState();
}

class _CreateEventGuestsScreenEditSheetState
    extends ConsumerState<CreateEventGuestsScreenEditSheet> {
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _customSeats;
  final FocusNode _customSeatsFocus = FocusNode();
  late int _seatsOption;

  bool get _isCustomSeats => SeatsChoice.isMoreOption(_seatsOption);

  @override
  void initState() {
    super.initState();
    final guest = widget.guest;
    _name = TextEditingController(text: guest.name);
    _phone = TextEditingController(
      text: '+${guest.phone.dialCode} ${guest.phone.number}',
    );
    _seatsOption = SeatsChoice.optionFor(guest.seats);
    _customSeats = TextEditingController(
      text: _isCustomSeats ? '${guest.seats}' : '',
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _customSeats.dispose();
    _customSeatsFocus.dispose();
    super.dispose();
  }

  void _selectSeats(int option) {
    setState(() => _seatsOption = option);
    if (_isCustomSeats) _customSeatsFocus.requestFocus();
  }

  void _save() {
    final seats = _isCustomSeats
        ? SeatsChoice.parseCustom(_customSeats.text)
        : _seatsOption;
    if (seats == null) {
      AppToast.errorToast(
        'quick_add_seats_invalid'.tr(
          args: ['${CreateEventFlowConstants.minCustomSeats}'],
        ),
      );
      return;
    }
    final result = ref
        .read(createEventFlowControllerProvider.notifier)
        .updateGuest(
          widget.guest.id,
          name: _name.text,
          phone: _phone.text,
          seats: seats,
        );
    final error = result.messageKey;
    if (error != null) {
      AppToast.errorToast(error.tr());
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return CreateEventFlowSheet(
      children: [
        Text(
          'create_guests_edit_title'.tr(),
          style: AppTextStyle.outfitMedium17.copyWith(color: AppColors.ink),
        ),
        CreateEventFlowFieldLabel(
          label: 'import_fix_name_label'.tr(),
          child: CreateEventFlowTextField(
            controller: _name,
            hint: 'quick_add_name_hint'.tr(),
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
        ),
        CreateEventFlowFieldLabel(
          label: 'import_fix_phone_label'.tr(),
          child: CreateEventFlowTextField(
            controller: _phone,
            hint: 'import_fix_phone_hint'.tr(),
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
          ),
        ),
        CreateEventFlowFieldLabel(
          label: 'quick_add_seats'.tr(),
          child: CreateEventFlowSeatChips(
            selected: _seatsOption,
            onSelected: _selectSeats,
            color: AppColors.mistLight,
          ),
        ),
        if (_isCustomSeats)
          CreateEventFlowTextField(
            controller: _customSeats,
            focusNode: _customSeatsFocus,
            hint: 'quick_add_custom_seats_hint'.tr(
              args: ['${CreateEventFlowConstants.minCustomSeats}'],
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(
                CreateEventFlowConstants.customSeatsDigits,
              ),
            ],
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
          ),
        AppPrimaryButton(
          label: 'import_fix_save'.tr(),
          icon: Assets.icons.checkIc,
          mirrorIconInRtl: false,
          onPressed: _save,
        ),
      ],
    );
  }
}
