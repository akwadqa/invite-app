import 'package:flutter/widgets.dart';

/// Rebuilds an input with the text direction of what the user typed: a
/// phone or number (`5512 8890`, `+974 55`) is left-to-right so its digits
/// keep their order in Arabic, any other text follows the app language.
///
/// [textAlign] keeps the text on the app language's start side, so the text
/// does not jump across the field when the direction changes.
class AppInputDirectionBuilder extends StatelessWidget {
  const AppInputDirectionBuilder({
    super.key,
    required this.controller,
    required this.builder,
  });

  final TextEditingController controller;
  final Widget Function(
    BuildContext context,
    TextDirection textDirection,
    TextAlign textAlign,
  )
  builder;

  static final RegExp _startsWithNumber = RegExp(r'^\s*[+0-9٠-٩]');

  @override
  Widget build(BuildContext context) {
    final appDirection = Directionality.of(context);
    final textAlign = appDirection == TextDirection.rtl
        ? TextAlign.right
        : TextAlign.left;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final textDirection = _startsWithNumber.hasMatch(value.text)
            ? TextDirection.ltr
            : appDirection;
        return builder(context, textDirection, textAlign);
      },
    );
  }
}
