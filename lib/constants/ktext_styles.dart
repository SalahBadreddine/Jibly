import 'package:flutter/material.dart';
// in case we need to change the font style, we use this package:
// import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';

class KtextStyles {
  static TextStyle head = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 40,
    fontWeight: FontWeight.bold,
  );

  static TextStyle subtitle = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bodyEmphasized = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );

  static TextStyle roleText = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle hintText = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static TextStyle UnderlinedhintText = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 16,
    fontWeight: FontWeight.normal,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.whiteColor.withOpacity(0.6),
  );

  static TextStyle bodyRegular = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 17,
    fontWeight: FontWeight.w400,
  );

  static TextStyle smalldescription = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 13,
    fontWeight: FontWeight.normal,
  );

  static TextStyle smalldescriptionBold = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 13,
    fontWeight: FontWeight.bold,
  );

  static TextStyle dashboardHead = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle cardTitle = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static TextStyle dateStyle = TextStyle(
    color: Color(0xFFA3A3B1),
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );

  static TextStyle fontNoteMedium = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static TextStyle fontNoteRegular = TextStyle(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static TextStyle caption1Regular = TextStyle(
    color: AppColors.translucentWhite,
    fontSize: 12,
    fontWeight: FontWeight.w400
  );

  static TextStyle b2MD = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 16,
    fontWeight: FontWeight.w500
  );
  
}
