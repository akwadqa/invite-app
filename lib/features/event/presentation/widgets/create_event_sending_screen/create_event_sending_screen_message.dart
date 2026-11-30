import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// "Sending your invitations" and who they go to.
class CreateEventSendingScreenMessage extends StatelessWidget {
  const CreateEventSendingScreenMessage({super.key, required this.guests});

  final int guests;

  static const double _titleLetterSpacing = 30 * -0.03;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Semantics(
          header: true,
          child: Text(
            'create_sending_title'.tr(),
            style: AppTextStyle.outfitMedium30.copyWith(
              color: AppColors.ink,
              height: 1.1,
              letterSpacing: _titleLetterSpacing,
            ),
          ),
        ),
        Text(
          'create_sending_body'.tr(args: ['$guests']),
          style: AppTextStyle.outfitRegular15.copyWith(
            color: AppColors.inkBody,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
