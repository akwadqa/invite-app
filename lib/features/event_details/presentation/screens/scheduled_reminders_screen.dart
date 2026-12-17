import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:invit/features/event/domain/model/event_model/event_model.dart';
import 'package:invit/features/event_details/domain/model/guest_report_model.dart';
import 'package:invit/features/event_details/domain/model/scheduled_reminder_model.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_actions_controller.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/event_details/presentation/utils/schedule_reminder_screen_args.dart';
import 'package:invit/features/event_details/presentation/utils/scheduled_reminder_status.dart';
import 'package:invit/features/event_details/presentation/widgets/scheduled_reminders_screen/scheduled_reminders_screen_card.dart';
import 'package:invit/features/event_details/presentation/widgets/scheduled_reminders_screen/scheduled_reminders_screen_intro.dart';
import 'package:invit/features/event_details/presentation/widgets/send_reminder_screen/send_reminder_screen_label.dart';
import 'package:invit/features/home/presentation/utils/home_event_format.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/application/router/app_routes.dart';
import 'package:invit/src/core/shared_widgets/app_dialogs.dart';
import 'package:invit/src/core/shared_widgets/app_empty_state.dart';
import 'package:invit/src/core/shared_widgets/app_error_widget.dart';
import 'package:invit/src/core/shared_widgets/app_primary_button.dart';
import 'package:invit/src/core/shared_widgets/app_screen_header.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/core/utils/functions/async_action_listener.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Status of an event whose reminders can be scheduled, as sent by the
/// backend.
const String _confirmedStatus = 'Confirmed';

/// The reminders of an event that go out by themselves at a set time:
/// upcoming ones (editable while still scheduled) and past ones.
class ScheduledRemindersScreen extends ConsumerWidget {
  const ScheduledRemindersScreen({super.key, required this.occasionId});

  final String occasionId;

  static const EdgeInsets _bottomPadding = EdgeInsets.fromLTRB(24, 8, 24, 0);
  static const EdgeInsets _bottomInset = EdgeInsets.only(bottom: 36);

  /// Only a confirmed event that has not started takes new reminders.
  static bool canSchedule(EventModel event) {
    final start = HomeEventFormat.dateOf(event);
    return event.status == _confirmedStatus &&
        start != null &&
        start.isAfter(ReminderTime.now());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      eventDetailsActionsControllerProvider(
        occasionId,
      ).select((state) => state.cancelReminder),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) => result.hasError
            ? AppToast.errorToast(result.error.toString())
            : AppToast.doneToast('scheduled_cancelled'.tr()),
      ),
    );

    final event = ref.watch(
      eventDetailsControllerProvider(ocassionId: occasionId),
    );
    final data = event.value;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: Column(
          children: [
            AppScreenHeader(
              title: 'scheduled_title'.tr(),
              subtitle: data?.title,
            ),
            Expanded(
              child: event.when(
                data: (data) => _ScheduledRemindersScreenBody(
                  event: data,
                  occasionId: occasionId,
                ),
                error: (error, _) => AppErrorWidget(
                  errorMsg: error.toString(),
                  onTap: ref
                      .read(
                        eventDetailsControllerProvider(
                          ocassionId: occasionId,
                        ).notifier,
                      )
                      .retry,
                ),
                loading: () => const _ScheduledRemindersScreenSkeleton(),
              ),
            ),
            if (data != null && canSchedule(data))
              SafeArea(
                top: false,
                minimum: _bottomInset,
                child: Padding(
                  padding: _bottomPadding,
                  child: AppPrimaryButton(
                    label: 'scheduled_add'.tr(),
                    icon: Assets.icons.plusIc,
                    mirrorIconInRtl: false,
                    onPressed: () => context.push(
                      AppRoutes.scheduleReminderScreen,
                      extra: ScheduleReminderScreenArgs(occasionId: occasionId),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ScheduledRemindersScreenBody extends ConsumerWidget {
  const _ScheduledRemindersScreenBody({
    required this.event,
    required this.occasionId,
  });

  final EventModel event;
  final String occasionId;

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(16, 8, 16, 24);
  static const double _gap = 8;
  static const double _sectionGap = 20;

  Future<void> _confirmCancel(
    BuildContext context,
    WidgetRef ref,
    ScheduledReminderModel reminder,
  ) async {
    final reminderId = reminder.reminderId;
    if (reminderId == null) return;
    final confirmed = await AppDialogs.confirm(
      context,
      title: 'scheduled_cancel_title'.tr(),
      message: 'scheduled_cancel_message'.tr(),
      cancelText: 'scheduled_cancel_keep'.tr(),
      confirmText: 'scheduled_cancel'.tr(),
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    ref
        .read(eventDetailsActionsControllerProvider(occasionId).notifier)
        .cancelScheduledReminder(reminderId);
  }

  List<Widget> _section(
    BuildContext context,
    WidgetRef ref, {
    required String label,
    required List<ScheduledReminderModel> reminders,
    required GuestReportModel report,
  }) => [
    const SizedBox(height: _sectionGap),
    SendReminderScreenLabel(label),
    for (final reminder in reminders) ...[
      ScheduledRemindersScreenCard(
        reminder: reminder,
        report: report,
        onEdit: () => context.push(
          AppRoutes.scheduleReminderScreen,
          extra: ScheduleReminderScreenArgs(
            occasionId: occasionId,
            reminder: reminder,
          ),
        ),
        onCancel: () => _confirmCancel(context, ref, reminder),
      ),
      const SizedBox(height: _gap),
    ],
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders =
        event.scheduledReminders ?? const <ScheduledReminderModel>[];
    final report = event.guestReport ?? const GuestReportModel();
    final upcoming = [
      for (final reminder in reminders)
        if (ScheduledReminderStatus.of(reminder.status)?.isUpcoming ?? false)
          reminder,
    ];
    final past = [
      for (final reminder in reminders)
        if (!(ScheduledReminderStatus.of(reminder.status)?.isUpcoming ??
            false))
          reminder,
    ];

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: ref
          .read(eventDetailsControllerProvider(ocassionId: occasionId).notifier)
          .refresh,
      child: ListView(
        padding: _padding,
        children: [
          const ScheduledRemindersScreenIntro(),
          if (reminders.isEmpty) ...[
            const SizedBox(height: _sectionGap),
            AppEmptyState(
              icon: Assets.icons.clockIc,
              title: 'scheduled_empty_title'.tr(),
              hint: 'scheduled_empty_hint'.tr(),
            ),
          ],
          if (upcoming.isNotEmpty)
            ..._section(
              context,
              ref,
              label: 'scheduled_upcoming'.tr(),
              reminders: upcoming,
              report: report,
            ),
          if (past.isNotEmpty)
            ..._section(
              context,
              ref,
              label: 'scheduled_history'.tr(),
              reminders: past,
              report: report,
            ),
        ],
      ),
    );
  }
}

class _ScheduledRemindersScreenSkeleton extends StatelessWidget {
  const _ScheduledRemindersScreenSkeleton();

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(16, 8, 16, 24);
  static const double _gap = 8;
  static const int _cards = 2;
  static const ScheduledReminderModel _placeholder = ScheduledReminderModel(
    audience: 'no_reply',
    scheduledAt: '2026-01-01 20:00:00',
    status: 'Scheduled',
  );

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: _padding,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const ScheduledRemindersScreenIntro(),
          const SizedBox(height: 20),
          for (var i = 0; i < _cards; i++) ...[
            ScheduledRemindersScreenCard(
              reminder: _placeholder,
              report: const GuestReportModel(),
              onEdit: () {},
              onCancel: () {},
            ),
            const SizedBox(height: _gap),
          ],
        ],
      ),
    );
  }
}
