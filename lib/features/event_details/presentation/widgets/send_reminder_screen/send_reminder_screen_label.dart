import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Small grey title above a section of the reminder screens.
class SendReminderScreenLabel extends StatelessWidget {
  const SendReminderScreenLabel(this.text, {super.key});

  final String text;

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(8, 0, 8, 8);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _padding,
      child: Text(
        text,
        style: AppTextStyle.outfitMedium13.copyWith(color: AppColors.inkLabel),
      ),
    );
  }
}
