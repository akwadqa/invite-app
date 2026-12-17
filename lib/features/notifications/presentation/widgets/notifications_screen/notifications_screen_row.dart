import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:invit/features/notifications/presentation/utils/notification_kind.dart';
import 'package:invit/features/notifications/presentation/utils/notifications_day.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// One notification: an icon for its kind, the subject with its time and
/// the full message.
class NotificationsScreenRow extends StatelessWidget {
  const NotificationsScreenRow({
    super.key,
    required this.notification,
    required this.showDivider,
  });

  final AppNotificationsModel notification;
  final bool showDivider;

  static const double _iconBoxSize = 34;
  static const double _iconBoxRadius = 11;
  static const double _iconSize = 17;
  static const double _lineHeight = 1.35;
  static const EdgeInsets _padding = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 14,
  );

  @override
  Widget build(BuildContext context) {
    final kind = NotificationKind.of(notification);
    final time = NotificationsDay.timeOf(notification);
    final subject = notification.subject?.trim() ?? '';
    final content = notification.content?.trim() ?? '';

    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.mistDivider))
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Container(
            width: _iconBoxSize,
            height: _iconBoxSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kind.surface,
              borderRadius: BorderRadius.circular(_iconBoxRadius),
            ),
            child: kind.icon.svg(
              width: _iconSize,
              height: _iconSize,
              colorFilter: ColorFilter.mode(kind.ink, BlendMode.srcIn),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(
                        subject,
                        style: AppTextStyle.outfitMedium15.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    if (time != null)
                      Text(
                        DateFormat.jm(context.locale.toString()).format(time),
                        style: AppTextStyle.outfitRegular12.copyWith(
                          color: AppColors.inkLabel,
                        ),
                      ),
                  ],
                ),
                if (content.isNotEmpty)
                  Text(
                    content,
                    style: AppTextStyle.outfitRegular13_5.copyWith(
                      color: AppColors.inkBody,
                      height: _lineHeight,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
