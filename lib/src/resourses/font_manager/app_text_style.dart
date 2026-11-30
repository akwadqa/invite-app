import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:invit/src/resourses/font_manager/font_manager.dart';

class AppTextStyle {
  /// Outfit has no Arabic letters: they are drawn with [AppFonts.readexPro].
  static TextStyle _outfit({
    required FontWeight fontWeight,
    required double fontSize,
    double? height,
    double? letterSpacing,
  }) => GoogleFonts.outfit(
    fontWeight: fontWeight,
    fontSize: fontSize,
    height: height,
    letterSpacing: letterSpacing,
  ).copyWith(fontFamilyFallback: const [AppFonts.readexPro]);

  //? Rubik semi bold :
  static TextStyle rubikSemiBold20 = GoogleFonts.rubik(
    fontWeight: FontWeight.w600,
    fontSize: 20,
  );
  static TextStyle rubikSemiBold18 = GoogleFonts.rubik(
    fontWeight: FontWeight.w600,
    fontSize: 18,
  );
  static TextStyle rubikSemiBold16 = GoogleFonts.rubik(
    fontWeight: FontWeight.w600,
    fontSize: 16,
  );
  static TextStyle rubikSemiBold14 = GoogleFonts.rubik(
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );

  //? Rubik medium :
  static TextStyle rubikMedium20 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 20,
  );

  static TextStyle rubikMedium18 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 18,
  );
  static TextStyle rubikMedium16 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );
  static TextStyle rubikMedium15 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 15,
  );
  static TextStyle rubikMedium14 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );
  static TextStyle rubikMedium12 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 12,
  );
  static TextStyle rubikMedium10 = GoogleFonts.rubik(
    fontWeight: FontWeight.w500,
    fontSize: 10,
  );

  //? Rubik regular :
  static TextStyle rubikRegular25 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 25,
  );

  static TextStyle rubikRegular20 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 20,
  );

  static TextStyle rubikRegular18 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 18,
  );

  static TextStyle rubikRegular16 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  static TextStyle rubikRegular14 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );

  static TextStyle rubikRegular13 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 13,
  );
  static TextStyle rubikRegular12 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );
  static TextStyle rubikRegular10 = GoogleFonts.rubik(
    fontWeight: FontWeight.w400,
    fontSize: 10,
  );

  //? Bold :
  static TextStyle rubikBold32 = GoogleFonts.rubik(
    fontWeight: FontWeight.w700,
    fontSize: 32,
  );
  static TextStyle rubikBold20 = GoogleFonts.rubik(
    fontWeight: FontWeight.w700,
    fontSize: 20,
  );
  static TextStyle rubikBold18 = GoogleFonts.rubik(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );

  //************************* Poppins ////////////// */
  static TextStyle poppinsMedium16 = GoogleFonts.poppins(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  //************************ Nunito ///////////////// */

  //? Semi bold :
  static TextStyle nunitoSemibold16 = GoogleFonts.nunitoSans(
    fontWeight: FontWeight.w600,
    fontSize: 16,
  );

  static TextStyle nunitoSemibold14 = GoogleFonts.nunitoSans(
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );

  //? Bold :
  static TextStyle nunitoBold16 = GoogleFonts.nunitoSans(
    fontWeight: FontWeight.w700,
    fontSize: 16,
  );

  //********************** INTER ////////////// */

  //? Regular :

  static TextStyle interRegular12 = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );
  static TextStyle interRegular14 = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );
  static TextStyle interRegular16 = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  //? Semi-bold :

  static TextStyle bodysmallSemibold = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );

  //? Bold :
  static TextStyle interBold18 = GoogleFonts.poppins(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );

  //***************** Cairo ******* */

  //? Regular
  static TextStyle cairoRegular20 = GoogleFonts.cairo(
    fontWeight: FontWeight.w400,
    fontSize: 20,
  );
  static TextStyle cairoRegular12 = GoogleFonts.cairo(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  //? Bold
  static TextStyle cairoBold12 = GoogleFonts.cairo(
    fontWeight: FontWeight.w700,
    fontSize: 12,
  );

  //**************** Outfit ******* */
  static TextStyle outfitRegular16 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );
  static TextStyle outfitRegular18 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 18,
  );
  static TextStyle outfitRegular15 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 1.5,
  );
  static TextStyle outfitRegular14 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );
  static TextStyle outfitRegular13 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 13,
  );
  static TextStyle outfitRegular12_5 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 12.5,
    height: 1.5,
  );
  static TextStyle outfitRegular12 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );
  static TextStyle outfitMedium48 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 48,
    height: 1,
  );
  static TextStyle outfitMedium11_5 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 11.5,
  );
  static TextStyle outfitMedium11 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 11,
  );
  static TextStyle outfitSemiBold24 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 24,
  );
  static TextStyle outfitSemiBold15 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 15,
  );
  static TextStyle outfitMedium30 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 30,
    height: 1.1,
    letterSpacing: -0.9,
  );
  static TextStyle outfitMedium26 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 26,
  );
  static TextStyle outfitMedium17 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 17,
  );
  static TextStyle outfitMedium16 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );
  static TextStyle outfitMedium14 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );
  static TextStyle outfitMedium13 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 13,
  );
  static TextStyle outfitSemiBold34 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 34,
    letterSpacing: -0.68,
  );
  static TextStyle outfitSemiBold14 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );
  static TextStyle outfitBold12 = _outfit(
    fontWeight: FontWeight.w700,
    fontSize: 12,
  );
  static TextStyle outfitBold15 = _outfit(
    fontWeight: FontWeight.w700,
    fontSize: 15,
  );
  static TextStyle outfitMedium36 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 36,
  );
  static TextStyle outfitSemiBold56 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 56,
  );
  static TextStyle outfitSemiBold64 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 64,
  );
  static TextStyle outfitSemiBold18 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 18,
  );
  static TextStyle outfitSemiBold22 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 22,
  );
  static TextStyle outfitSemiBold13_5 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 13.5,
  );
  static TextStyle outfitMedium18 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 18,
  );
  static TextStyle outfitSemiBold20 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 20,
  );
  static TextStyle outfitMedium34 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 34,
    letterSpacing: -0.68,
  );
  static TextStyle outfitMedium25 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 25,
    height: 1.15,
  );
  static TextStyle outfitMedium22 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 22,
  );
  static TextStyle outfitMedium21 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 21,
  );
  static TextStyle outfitSemiBold21 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 21,
  );
  static TextStyle outfitMedium19 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 19,
  );
  static TextStyle outfitMedium20 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 20,
  );
  static TextStyle outfitMedium15_5 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 15.5,
  );
  static TextStyle outfitMedium15 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 15,
  );
  static TextStyle outfitMedium14_5 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 14.5,
  );
  static TextStyle outfitMedium13_5 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 13.5,
  );
  static TextStyle outfitMedium12_5 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 12.5,
  );
  static TextStyle outfitMedium12 = _outfit(
    fontWeight: FontWeight.w500,
    fontSize: 12,
  );
  static TextStyle outfitSemiBold26 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 26,
  );
  static TextStyle outfitSemiBold19 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 19,
  );
  static TextStyle outfitSemiBold13 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 13,
  );
  static TextStyle outfitSemiBold16 = _outfit(
    fontWeight: FontWeight.w600,
    fontSize: 16,
  );
  static TextStyle outfitRegular13_5 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 13.5,
  );
  static TextStyle outfitRegular11 = _outfit(
    fontWeight: FontWeight.w400,
    fontSize: 11,
  );

  //*************** Plus jakarta */
  static TextStyle plusBold18 = GoogleFonts.plusJakartaSans(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );
}
