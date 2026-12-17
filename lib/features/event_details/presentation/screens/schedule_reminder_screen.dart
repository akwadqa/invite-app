import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:invit/features/event_details/domain/model/guest_report_model.dart';
import 'package:invit/features/event_details/domain/model/schedule_reminder_result_model.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/event_details/presentation/controller/schedule_reminder_controller.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/event_details/presentation/utils/schedule_reminder_screen_args.dart';
import 'package:invit/features/event_details/presentation/widgets/schedule_reminder_screen/schedule_reminder_screen_when.dart';
import 'package:invit/features/event_details/presentation/widgets/send_reminder_screen/send_reminder_screen_audiences.dart';
import 'package:invit/features/event_details/presentation/widgets/send_reminder_screen/send_reminder_screen_cost.dart';
import 'package:invit/features/event_details/presentation/widgets/send_reminder_screen/send_reminder_screen_label.dart';
import 'package:invit/features/event_details/presentation/widgets/send_reminder_screen/send_reminder_screen_preview.dart';
import 'package:invit/features/home/presentation/controller/home_controller.dart';
import 'package:invit/features/home/presentation/utils/home_event_format.dart';
import 'package:invit/features/payment/presentation/utils/offer_recharge.dart';
import 'package:invit/features/payment/presentation/utils/recharge_request.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_screen_header.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/core/utils/functions/async_action_listener.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Schedule a WhatsApp reminder of an event, or edit one that has not gone
/// out yet: who gets it, when, the message and what it will cost.
class ScheduleReminderScreen extends ConsumerWidget {
  const ScheduleReminderScreen({super.key, required this.args});

  final ScheduleReminderScreenArgs args;

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(16, 8, 16, 24);
  static const EdgeInsets _bottomPadding = EdgeInsets.fromLTRB(24, 8, 24, 0);
  static const EdgeInsets _bottomInset = EdgeInsets.only(bottom: 36);
  static const EdgeInsets _notePadding = EdgeInsets.fromLTRB(8, 10, 8, 0);
  static const double _sectionGap = 20;
  static const double _blockGap = 16;

  ScheduleReminderControllerProvider get _provider =>
      scheduleReminderControllerProvider(args.occasionId, args.reminder);

  Future<void> _submit(WidgetRef ref) async {
    final error = await ref.read(_provider.notifier).submit();
    if (error != null) AppToast.errorToast(error.messageKey.tr());
  }

  Future<void> _onSubmitted(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<ScheduleReminderResultModel?> result,
  ) async {
    if (result.hasError) {
      AppToast.errorToast(result.error.toString());
      return;
    }
    final data = result.value;
    if (data?.balanceWarning ?? false) {
      // Scheduled, but today's balance would not cover it: offer a top-up.
      final needed = data?.needed ?? 0;
      final available = data?.available ?? 0;
      await offerRecharge(
        context,
        ref,
        message: 'schedule_low_balance'.tr(args: ['$needed', '$available']),
        balance: available,
        request: RechargeRequest(needed: needed, eventId: args.occasionId),
      );
    } else if (args.isEditing) {
      AppToast.doneToast('schedule_updated'.tr());
    } else {
      final at = ReminderTime.parse(data?.scheduledAt);
      final locale = context.locale.toString();
      AppToast.doneToast(
        at == null
            ? 'schedule_done_plain'.tr()
            : 'schedule_done'.tr(
                args: [
                  '${DateFormat('EEE, d MMM', locale).format(at)} · '
                      '${DateFormat.jm(locale).format(at)}',
                ],
              ),
      );
    }
    if (context.mounted && context.canPop()) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      _provider.select((state) => state.submit),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) => _onSubmitted(context, ref, result),
      ),
    );

    final eventProvider = eventDetailsControllerProvider(
      ocassionId: args.occasionId,
    );
    final title = ref.watch(
      eventProvider.select((event) => event.value?.title),
    );
    final eventStart = ref.watch(
      eventProvider.select(
        (event) => switch (event.value) {
          final data? => HomeEventFormat.dateOf(data),
          null => null,
        },
      ),
    );
    final report = ref.watch(
      eventProvider.select(
        (event) => event.value?.guestReport ?? const GuestReportModel(),
      ),
    );
    final balance = ref.watch(
      homeControllerProvider.select(
        (home) => home.value?.remainingBalance?.toInt(),
      ),
    );
    final state = ref.watch(_provider);
    final canSubmit =
        state.scheduledAt != null &&
        state.timeError(start: eventStart, now: ReminderTime.now()) == null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: Column(
          children: [
            AppScreenHeader(
              title: args.isEditing
                  ? 'schedule_edit_title'.tr()
                  : 'schedule_title'.tr(),
              subtitle: title,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: _padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SendReminderScreenLabel('reminder_who'.tr()),
                    SendReminderScreenAudiences(
                      report: report,
                      selected: state.audience,
                      onSelected: ref.read(_provider.notifier).selectAudience,
                    ),
                    const SizedBox(height: _sectionGap),
                    SendReminderScreenLabel('schedule_when'.tr()),
                    ScheduleReminderScreenWhen(
                      args: args,
                      eventStart: eventStart,
                    ),
                    const SizedBox(height: _sectionGap),
                    SendReminderScreenLabel('reminder_what'.tr()),
                    SendReminderScreenPreview(
                      occasionId: args.occasionId,
                      audience: state.audience,
                    ),
                    const SizedBox(height: _blockGap),
                    SendReminderScreenCost(
                      cost: state.audience.costIn(report),
                      balance: balance,
                    ),
                    Padding(
                      padding: _notePadding,
                      child: Text(
                        'schedule_cost_note'.tr(),
                        style: AppTextStyle.outfitRegular12_5.copyWith(
                          color: AppColors.inkLabel,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              minimum: _bottomInset,
              child: Padding(
                padding: _bottomPadding,
                child: AppPrimaryButton(
                  label: args.isEditing
                      ? 'schedule_save'.tr()
                      : 'schedule_submit'.tr(),
                  icon: Assets.icons.clockIc,
                  mirrorIconInRtl: false,
                  isEnabled: canSubmit,
                  onPressed: () => _submit(ref),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
