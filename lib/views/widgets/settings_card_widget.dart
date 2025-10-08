import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';

class SettingsCardWidget extends StatelessWidget {
  const SettingsCardWidget({
    super.key,
    required this.settings,
    this.logout = false,
  });

  final List<List<dynamic>> settings;
  final bool logout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: GradientBoxBorder(
          gradient: logout
              ? LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.error4,
                    AppColors.error4.withOpacity(0.5),
                    AppColors.error4.withOpacity(0),
                  ],
                  stops: [0, 0.2, 1],
                )
              : RadialGradient(
                  center: Alignment(0, -1),
                  radius: 1,
                  colors: [AppColors.main500, AppColors.main500.withOpacity(0)],
                  stops: [0.0, 1],
                ),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF111018).withOpacity(0.9),
            Colors.transparent,
            Color(0xFF111018).withOpacity(0.7),
          ],
          stops: [0, 0.5, 1],
        ),
        // TODO: style the border
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          spacing: 30,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            settings.length,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GestureDetector(
                onTap: settings.elementAt(index)[3],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          settings.elementAt(index)[0],
                          color: logout
                              ? AppColors.textError
                              : AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                          size: 25,
                        ),
                        SizedBox(width: 8),
                        Text(
                          settings.elementAt(index)[1],
                          style: GoogleFonts.montserrat(
                            color: logout
                                ? AppColors.textError
                                : AppColors.whiteColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    settings.elementAt(index)[2],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
