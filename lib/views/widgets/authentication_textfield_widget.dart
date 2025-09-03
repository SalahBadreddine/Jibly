import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';

class AuthenticationTextfieldWidget extends StatefulWidget {
  const AuthenticationTextfieldWidget({
    super.key,
    required this.title,
    required this.hintText,
    this.isUnderlined = false,
  });

  final String title;
  final String hintText;
  final bool isUnderlined;

  @override
  State<AuthenticationTextfieldWidget> createState() =>
      _AuthenticationTextfieldWidgetState();
}

class _AuthenticationTextfieldWidgetState
    extends State<AuthenticationTextfieldWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: GoogleFonts.montserrat(
            color: AppColors.whiteColor,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.whiteColor.withOpacity(0),
                    AppColors.whiteColor.withOpacity(0.1),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.5, 1],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: widget.isUnderlined
                      ? KtextStyles.UnderlinedhintText
                      : KtextStyles.hintText,
                  contentPadding: EdgeInsets.all(10),
                  filled: true,
                  fillColor: Colors.transparent,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: AppColors.whiteColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: AppColors.whiteColor.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
                style: widget.isUnderlined
                    ? KtextStyles.UnderlinedhintText
                    : KtextStyles.hintText,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
