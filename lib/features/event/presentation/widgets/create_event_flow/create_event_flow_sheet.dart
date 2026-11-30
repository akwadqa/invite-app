import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';

/// White bottom sheet with a drag handle, kept above the keyboard. Used by
/// the small forms of the create event steps.
class CreateEventFlowSheet extends StatelessWidget {
  const CreateEventFlowSheet({super.key, required this.children});

  final List<Widget> children;

  static const double _radius = 32;
  static const double _handleWidth = 40;
  static const double _handleHeight = 5;
  static const double _handleRadius = 3;
  static const double _bottomInset = 30;
  static const double _gap = 16;
  static const EdgeInsets _padding = EdgeInsets.fromLTRB(20, 10, 20, 0);

  /// Opens [sheet] over the whole app.
  static Future<void> show(BuildContext context, Widget sheet) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlay,
      elevation: 0,
      builder: (_) => sheet,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom +
        _bottomInset;

    return Container(
      width: double.infinity,
      padding: _padding.copyWith(bottom: bottom),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(_radius)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _gap,
          children: [
            Center(
              child: Container(
                width: _handleWidth,
                height: _handleHeight,
                decoration: BoxDecoration(
                  color: AppColors.mistDark,
                  borderRadius: BorderRadius.circular(_handleRadius),
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
