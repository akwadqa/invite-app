import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';
import 'package:toastification/toastification.dart';

class AppToast {
  static void errorToast(String message) {
    if (message.isEmpty) {
      message = 'Error , please try again later';
    }
    message = message.replaceAll('Exception:', '').trim();

    if (message.contains('null')) message = 'Error , please try again later';

    _show(_ToastKind.error, message);
  }

  static void doneToast(String message) => _show(_ToastKind.success, message);

  static void infoToast(String message) =>
      _show(_ToastKind.info, message, duration: const Duration(seconds: 3));

  static void _show(
    _ToastKind kind,
    String message, {
    Duration duration = const Duration(seconds: 5),
  }) {
    toastification.dismissAll();
    toastification.showCustom(
      autoCloseDuration: duration,
      alignment: Alignment.bottomCenter,
      // Keeps the package's swipe-to-dismiss and pause-on-touch behavior.
      builder: (context, item) => BuiltInContainer(
        item: item,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        closeOnClick: false,
        pauseOnHover: true,
        dragToClose: true,
        callbacks: const ToastificationCallbacks(),
        child: _ToastBanner(kind: kind, message: message),
      ),
    );
  }
}

enum _ToastKind {
  error(
    AppColors.danger,
    AppColors.dangerLight,
    AppColors.dangerInk,
    Icons.error_outline_rounded,
  ),
  success(
    AppColors.success,
    AppColors.successLight,
    AppColors.successInk,
    Icons.check_circle_outline_rounded,
  ),
  info(
    AppColors.accent,
    AppColors.accentLight,
    AppColors.accentInk,
    Icons.info_outline_rounded,
  );

  const _ToastKind(this.accent, this.surface, this.ink, this.icon);

  final Color accent;
  final Color surface;
  final Color ink;
  final IconData icon;
}

/// Tinted banner, same look as the app's info/notice banners.
class _ToastBanner extends StatelessWidget {
  const _ToastBanner({required this.kind, required this.message});

  final _ToastKind kind;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: kind.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kind.accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(kind.icon, color: kind.accent, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: AppTextStyle.outfitRegular14.copyWith(
                color: kind.ink,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
