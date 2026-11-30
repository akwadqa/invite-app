import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:invit/features/auth/widgets/auth_hero.dart';
import 'package:invit/features/settings/presentation/widgets/profile_screen/profile_screen_language_sheet.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/core/shared_widgets/app_language_button.dart';

/// Brand hero with the language picker in its top corner, so the language
/// can be chosen before signing in.
class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  static const double _markSize = 84;
  static const double _languageTop = 12;
  static const double _languageEnd = 16;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AuthHero(
          child: Assets.icons.authBrandMark.svg(
            width: _markSize,
            height: _markSize,
          ),
        ),
        PositionedDirectional(
          top: MediaQuery.paddingOf(context).top + _languageTop,
          end: _languageEnd,
          child: AppLanguageButton(
            label: ProfileScreenLanguage.of(context.locale).nameKey.tr(),
            onTap: () => ProfileScreenLanguageSheet.show(context),
          ),
        ),
      ],
    );
  }
}
