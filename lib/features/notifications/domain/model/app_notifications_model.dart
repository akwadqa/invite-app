import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notifications_model.freezed.dart';
part 'app_notifications_model.g.dart';

/// One entry of `get_notification_logs`, e.g. a scheduled reminder that was
/// not sent. [creation] is the server time (`2026-12-16 18:54:45.958700`).
@freezed
abstract class AppNotificationsModel with _$AppNotificationsModel {
  const factory AppNotificationsModel({
    String? subject,
    String? content,
    String? creation,
  }) = _AppNotificationsModel;

  factory AppNotificationsModel.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationsModelFromJson(json);
}
