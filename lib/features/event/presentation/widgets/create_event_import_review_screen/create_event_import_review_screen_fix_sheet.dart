import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/presentation/controller/create_event_flow/create_event_flow_controller.dart';
import 'package:invit/features/event/presentation/controller/create_event_flow/create_event_flow_state.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_field.dart';
import 'package:invit/features/event/presentation/widgets/create_event_flow/create_event_flow_sheet.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Sheet to correct one uploaded row's name and number.
class CreateEventImportReviewScreenFixSheet extends ConsumerStatefulWidget {
  const CreateEventImportReviewScreenFixSheet({super.key, required this.entry});

  final GuestImportEntry entry;

  static Future<void> show(
    BuildContext context, {
    required GuestImportEntry entry,
  }) => CreateEventFlowSheet.show(
    context,
    CreateEventImportReviewScreenFixSheet(entry: entry),
  );

  @override
  ConsumerState<CreateEventImportReviewScreenFixSheet> createState() =>
      _CreateEventImportReviewScreenFixSheetState();
}

class _CreateEventImportReviewScreenFixSheetState
    extends ConsumerState<CreateEventImportReviewScreenFixSheet> {
  late final TextEditingController _name;
  late final TextEditingController _phone;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.entry.name);
    _phone = TextEditingController(text: widget.entry.rawPhone);
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    ref
        .read(createEventFlowControllerProvider.notifier)
        .updateImportEntry(
          widget.entry.id,
          name: _name.text,
          phone: _phone.text,
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return CreateEventFlowSheet(
      children: [
        Text(
          'import_fix_title'.tr(args: ['${widget.entry.rowNumber}']),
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
            onSubmitted: (_) => _save(),
          ),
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
