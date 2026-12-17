import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:invit/features/event_details/presentation/utils/reminder_time.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';

/// Notifications of one day, in list order. [day] is `null` for the ones
/// without a readable time.
typedef NotificationsDayGroup = ({
  DateTime? day,
  List<AppNotificationsModel> items,
});

/// Groups the notifications by day and names the days. Server times are
/// Qatar time, so "today" is the Qatar date.
abstract class NotificationsDay {
  static DateTime? timeOf(AppNotificationsModel notification) =>
      DateTime.tryParse(notification.creation ?? '');

  static DateTime _dayOf(DateTime time) =>
      DateTime(time.year, time.month, time.day);

  /// Consecutive notifications of the same day form one group.
  static List<NotificationsDayGroup> group(
    List<AppNotificationsModel> notifications,
  ) {
    final groups = <NotificationsDayGroup>[];
    for (final notification in notifications) {
      final time = timeOf(notification);
      final day = time == null ? null : _dayOf(time);
      final last = groups.lastOrNull;
      if (last != null && last.day == day) {
        groups[groups.length - 1] = (
          day: day,
          items: [...last.items, notification],
        );
      } else {
        groups.add((day: day, items: [notification]));
      }
    }
    return groups;
  }

  /// "Today", "Yesterday" or "Mon, 14 Dec 2026"; "Earlier" without a day.
  static String label(BuildContext context, DateTime? day) {
    if (day == null) return 'notifications_earlier'.tr();
    final today = _dayOf(ReminderTime.now());
    final days = today.difference(day).inDays;
    if (days == 0) return 'home_today'.tr();
    if (days == 1) return 'notifications_yesterday'.tr();
    return DateFormat('EEE, d MMM yyyy', context.locale.toString()).format(day);
  }
}
