import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:invit/features/notifications/presentation/controller/app_notifications_controller.dart';
import 'package:invit/features/notifications/presentation/utils/notifications_day.dart';
import 'package:invit/features/notifications/presentation/widgets/notifications_screen/notifications_screen_day_group.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_empty_state.dart';
import 'package:invit/src/core/shared_widgets/app_error_widget.dart';
import 'package:invit/src/core/shared_widgets/app_pagination_widget.dart';
import 'package:invit/src/core/shared_widgets/app_screen_header.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// What happened on the user's events that they should know about, e.g. a
/// scheduled reminder that was not sent. Grouped by day, newest first.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(16, 8, 16, 24);
  static const double _groupGap = 18;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(appNotificationsControllerProvider);
    final controller = ref.read(appNotificationsControllerProvider.notifier);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: Column(
          children: [
            AppScreenHeader(
              title: 'notifications_title'.tr(),
              subtitle: 'notifications_subtitle'.tr(),
            ),
            Expanded(
              child: notifications.when(
                data: (items) => AppPaginationWidget(
                  enablePullDown: true,
                  onRefresh: controller.refresh,
                  onLoading: (_) => controller.loadNextPage(),
                  child: ListView(
                    padding: _padding,
                    children: [
                      if (items.isEmpty)
                        AppEmptyState(
                          icon: Assets.icons.bellIc,
                          title: 'notifications_empty_title'.tr(),
                          hint: 'notifications_empty_hint'.tr(),
                        )
                      else
                        for (final group in NotificationsDay.group(items)) ...[
                          NotificationsScreenDayGroup(group: group),
                          const SizedBox(height: _groupGap),
                        ],
                    ],
                  ),
                ),
                error: (error, _) => AppErrorWidget(
                  errorMsg: error.toString(),
                  onTap: controller.retry,
                ),
                loading: () => const _NotificationsScreenSkeleton(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationsScreenSkeleton extends StatelessWidget {
  const _NotificationsScreenSkeleton();

  static const AppNotificationsModel _placeholder = AppNotificationsModel(
    subject: 'Reminder not sent',
    content:
        'The scheduled reminder for your event was not sent. Nothing was '
        'charged.',
    creation: '2030-01-01 12:00:00',
  );
  static const int _rows = 3;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: NotificationsScreen._padding,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          NotificationsScreenDayGroup(
            group: (
              day: null,
              items: List.filled(_rows, _placeholder),
            ),
          ),
        ],
      ),
    );
  }
}
