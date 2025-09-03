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

  static TextStyle buttonText = GoogleFonts.inter(
    color: AppColors.whiteColor,
    fontSize: 15,
    fontWeight: FontWeight.normal,
  );

  static TextStyle roleText =  GoogleFonts.montserrat(
    color: AppColors.whiteColor,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
}
