import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';
import 'package:toastification/toastification.dart';

enum ToastKind { error, success, info }

class _Palette {
  const _Palette(this.accent, this.surface, this.ink, this.icon);
  final Color accent;
  final Color surface;
  final Color ink;
  final IconData icon;

  static _Palette of(ToastKind kind) => switch (kind) {
    ToastKind.error => const _Palette(
      AppColors.danger,
      AppColors.dangerLight,
      AppColors.dangerInk,
      Icons.error_outline_rounded,
    ),
    ToastKind.success => const _Palette(
      AppColors.success,
      AppColors.successLight,
      AppColors.successInk,
      Icons.check_circle_outline_rounded,
    ),
    ToastKind.info => const _Palette(
      AppColors.accent,
      AppColors.accentLight,
      AppColors.accentInk,
      Icons.info_outline_rounded,
    ),
  };
}

/// A: white card with a tinted icon circle, like the app cards.
class ToastCardA extends StatelessWidget {
  const ToastCardA({super.key, required this.kind, required this.message});
  final ToastKind kind;
  final String message;

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(kind);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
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
            decoration: BoxDecoration(color: p.surface, shape: BoxShape.circle),
            child: Icon(p.icon, color: p.accent, size: 20),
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

/// B: dark ink pill with a colored accent icon.
class ToastPillB extends StatelessWidget {
  const ToastPillB({super.key, required this.kind, required this.message});
  final ToastKind kind;
  final String message;

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(kind);
    final iconColor = switch (kind) {
      ToastKind.error => AppColors.rose,
      ToastKind.success => AppColors.accentSecondary,
      ToastKind.info => AppColors.mistDark,
    };
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(p.icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: AppTextStyle.outfitRegular14.copyWith(
                color: AppColors.white,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// C: tinted banner, same look as the app's info/notice banners.
class ToastBannerC extends StatelessWidget {
  const ToastBannerC({super.key, required this.kind, required this.message});
  final ToastKind kind;
  final String message;

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(kind);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(p.icon, color: p.accent, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: AppTextStyle.outfitRegular14.copyWith(
                color: p.ink,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void showVariant(String variant, ToastKind kind, String message) {
  toastification.dismissAll(delayForAnimation: false);
  toastification.showCustom(
    autoCloseDuration: const Duration(seconds: 30),
    alignment: Alignment.bottomCenter,
    builder: (context, holder) => switch (variant) {
      'A' => ToastCardA(kind: kind, message: message),
      'B' => ToastPillB(kind: kind, message: message),
      _ => ToastBannerC(kind: kind, message: message),
    },
  );
}
