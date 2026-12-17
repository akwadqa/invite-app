import 'package:flutter/painting.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';

/// Where a scheduled reminder is: `Scheduled → Sending → Sent / Skipped /
/// Failed`, or `Cancelled` by the host or an event date change.
enum ScheduledReminderStatus {
  scheduled(
    apiValue: 'Scheduled',
    labelKey: 'scheduled_status_scheduled',
    background: AppColors.accentLight,
    foreground: AppColors.accentInk,
    dot: AppColors.accent,
  ),
  sending(
    apiValue: 'Sending',
    labelKey: 'scheduled_status_sending',
    background: AppColors.mist,
    foreground: AppColors.primary,
    dot: AppColors.primary,
  ),
  sent(
    apiValue: 'Sent',
    labelKey: 'scheduled_status_sent',
    background: AppColors.successLight,
    foreground: AppColors.success,
    dot: AppColors.successDot,
  ),
  skipped(
    apiValue: 'Skipped',
    labelKey: 'scheduled_status_skipped',
    background: AppColors.declinedSurface,
    foreground: AppColors.declinedInk,
    dot: AppColors.inkFaint,
  ),
  failed(
    apiValue: 'Failed',
    labelKey: 'scheduled_status_failed',
    background: AppColors.dangerLight,
    foreground: AppColors.dangerInk,
    dot: AppColors.danger,
  ),
  cancelled(
    apiValue: 'Cancelled',
    labelKey: 'scheduled_status_cancelled',
    background: AppColors.declinedSurface,
    foreground: AppColors.declinedInk,
    dot: AppColors.inkFaint,
  );

  const ScheduledReminderStatus({
    required this.apiValue,
    required this.labelKey,
    required this.background,
    required this.foreground,
    required this.dot,
  });

  final String apiValue;
  final String labelKey;
  final Color background;
  final Color foreground;
  final Color dot;

  /// Still waiting for its time: the only status that can be edited or
  /// cancelled.
  bool get isUpcoming => this == scheduled || this == sending;

  /// `null` for an unknown status.
  static ScheduledReminderStatus? of(String? apiValue) =>
      values.where((status) => status.apiValue == apiValue).firstOrNull;
}

/// Why a reminder was not sent (`skip_reason`).
enum ReminderSkipReason {
  insufficientBalance({'insufficient_balance'}, 'scheduled_skip_balance'),
  noGuests({'no_guests'}, 'scheduled_skip_no_guests'),
  eventCancelled({'event_cancelled'}, 'scheduled_skip_event_cancelled'),
  eventStarted({'event_started'}, 'scheduled_skip_event_started'),
  eventDateChanged({'event_date_changed'}, 'scheduled_skip_date_changed'),
  templateNotAvailable({
    'template_not_available',
  }, 'scheduled_skip_template'),
  noSubscription({
    'no_subscription',
    'subscription_expired',
  }, 'scheduled_skip_subscription'),
  sendFailed({'send_failed'}, 'scheduled_skip_send_failed');

  const ReminderSkipReason(this.apiValues, this.messageKey);

  final Set<String> apiValues;
  final String messageKey;

  /// `null` when there is no reason or it is unknown.
  static ReminderSkipReason? of(String? apiValue) => values
      .where((reason) => reason.apiValues.contains(apiValue))
      .firstOrNull;
}
