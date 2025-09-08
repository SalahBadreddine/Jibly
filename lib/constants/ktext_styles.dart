import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';

class KtextStyles {
  static TextStyle head = GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 40,
    fontWeight: FontWeight.bold,
  );

  static TextStyle subtitle = GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bodyEmphasized = GoogleFonts.inter(
    color: AppColors.whiteColor,
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );

  static TextStyle roleText = GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle hintText = GoogleFonts.montserrat(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static TextStyle UnderlinedhintText = GoogleFonts.montserrat(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 16,
    fontWeight: FontWeight.normal,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.whiteColor.withOpacity(0.6),
  );

  static TextStyle bodyRegular = GoogleFonts.roboto(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 17,
    fontWeight: FontWeight.w400,
  );

  static TextStyle smalldescription = GoogleFonts.montserrat(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 13,
    fontWeight: FontWeight.normal,
  );

   static TextStyle smalldescriptionBold = GoogleFonts.montserrat(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 13,
    fontWeight: FontWeight.bold,
  );

  static TextStyle dashboardHead = GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle cardTitle = GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static TextStyle dateStyle = GoogleFonts.inter(
    color: Color(0xFFA3A3B1),
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );

   static TextStyle fontNoteMedium = GoogleFonts.inter(
    color: AppColors.whiteColor,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static TextStyle fontNoteRegular= GoogleFonts.inter(
    color: AppColors.whiteColor.withOpacity(0.6),
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
}
