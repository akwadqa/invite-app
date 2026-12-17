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
        child: _ToastCard(kind: kind, message: message),
      ),
    );
  }
}

enum _ToastKind {
  error(AppColors.danger, AppColors.dangerLight, Icons.error_outline_rounded),
  success(
    AppColors.success,
    AppColors.successLight,
    Icons.check_circle_outline_rounded,
  ),
  info(AppColors.accent, AppColors.accentLight, Icons.info_outline_rounded);

  const _ToastKind(this.accent, this.surface, this.icon);

  final Color accent;
  final Color surface;
  final IconData icon;
}

/// White card with a tinted icon circle, like the app cards.
class _ToastCard extends StatelessWidget {
  const _ToastCard({required this.kind, required this.message});

  final _ToastKind kind;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.mistOutline),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: kind.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(kind.icon, color: kind.accent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: AppTextStyle.outfitRegular14.copyWith(
                color: AppColors.ink,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
