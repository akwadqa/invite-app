import 'package:easy_localization/easy_localization.dart';

/// Reminder times are Qatar local time, like the event's `date_time`, and
/// are compared and sent as such whatever the device's time zone is.
abstract class ReminderTime {
  static const Duration _qatarOffset = Duration(hours: 3);
  static const String _apiPattern = 'yyyy-MM-dd HH:mm:ss';

  /// The API always takes Latin digits, whatever the app language is.
  static const String _apiLocale = 'en';

  /// The current wall-clock time in Qatar.
  static DateTime now() {
    final qatar = DateTime.now().toUtc().add(_qatarOffset);
    return DateTime(
      qatar.year,
      qatar.month,
      qatar.day,
      qatar.hour,
      qatar.minute,
      qatar.second,
    );
  }

  /// Reads an API time (`2026-12-16 20:54:45`, fractions allowed).
  static DateTime? parse(String? value) => DateTime.tryParse(value ?? '');

  /// `2026-12-16 20:54:00` for `scheduled_at`.
  static String toApi(DateTime time) =>
      DateFormat(_apiPattern, _apiLocale).format(time);
}
