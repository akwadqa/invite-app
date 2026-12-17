import 'package:flutter/painting.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';

/// How a notification is drawn, picked from its backend `subject`. Only the
/// icon and its colors depend on it; the text always comes from the server.
enum NotificationKind {
  /// Something did not happen and may need the user (a reminder not sent).
  problem(
    subjects: {'Reminder not sent'},
    surface: AppColors.dangerLight,
    ink: AppColors.dangerInk,
  ),

  /// Something was stopped for the user (a reminder cancelled).
  cancelled(
    subjects: {'Reminder cancelled'},
    surface: AppColors.declinedSurface,
    ink: AppColors.declinedInk,
  ),

  /// Anything else.
  general(subjects: {}, surface: AppColors.mistSoft, ink: AppColors.ink);

  const NotificationKind({
    required this.subjects,
    required this.surface,
    required this.ink,
  });

  final Set<String> subjects;
  final Color surface;
  final Color ink;

  SvgGenImage get icon => switch (this) {
    NotificationKind.problem => Assets.icons.bubbleAlertIc,
    NotificationKind.cancelled => Assets.icons.closeIc,
    NotificationKind.general => Assets.icons.bellIc,
  };

  static NotificationKind of(AppNotificationsModel notification) =>
      values
          .where((kind) => kind.subjects.contains(notification.subject?.trim()))
          .firstOrNull ??
      general;
}
