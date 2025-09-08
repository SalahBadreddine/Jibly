import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';

class EditProfileTextfieldWidget extends StatefulWidget {
  const EditProfileTextfieldWidget({
    super.key,
    required this.title,
    required this.initialValue,
    this.leading,
    this.fixedWidth = false,
    this.trailing,
  });

  final String title;
  final String initialValue;
  final Widget? leading;
  final bool fixedWidth;
  final Widget? trailing;

  @override
  State<EditProfileTextfieldWidget> createState() =>
      _EditProfileTextfieldWidgetState();
}

class _EditProfileTextfieldWidgetState
    extends State<EditProfileTextfieldWidget> {
  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      width: widget.fixedWidth ? 180 : double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.blackColor.withOpacity(0.4),
        border: GradientBoxBorder(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppColors.accent500, AppColors.whiteColor.withOpacity(0)],
            stops: [0, 1],
          ),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (widget.leading != null) widget.leading!,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: GoogleFonts.roboto(
                    color: AppColors.darkgray7,
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                TextFormField(
                  initialValue: widget.initialValue,
                  style: GoogleFonts.roboto(
                    color: AppColors.whiteColor,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
          if (widget.trailing != null) widget.trailing!
        ],
      ),
    );
  }
}
