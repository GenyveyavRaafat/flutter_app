import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/font_helper.dart';

class TextStyles {
  // White Styles
  static TextStyle get font14White => GoogleFonts.tajawal(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.white,
      );

  static TextStyle get font16White => GoogleFonts.tajawal(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.white,
      );

  static TextStyle get font18WhiteSemiBold => GoogleFonts.tajawal(
        fontSize: 18.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.white,
      );
   static TextStyle get font16WhiteSemiBold => GoogleFonts.tajawal(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.white,
      );
         static TextStyle get font14WhiteSemiBold => GoogleFonts.tajawal(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.white,
      );

  static TextStyle get font20WhiteBold => GoogleFonts.tajawal(
        fontSize: 20.sp,
        fontWeight: FontWeightHelper.bold,
        color: ColorsManager.white,
      );

  // Black Styles
  static TextStyle get font14black => GoogleFonts.tajawal(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.black,
      );

  static TextStyle get font16blackSemiBold => GoogleFonts.tajawal(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.black,
      );
 static TextStyle get font14blackSemiBold => GoogleFonts.tajawal(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.black,
      );

  static TextStyle get font18blackSemiBold => GoogleFonts.tajawal(
        fontSize: 18.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.black,
      );
}
