import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';

//TODO: enhance this card, make it more responsive, not satisfied ...

class DashboardTaskCardWidget extends StatelessWidget {
  const DashboardTaskCardWidget({
    super.key,
    required this.icon,
    required this.destination,
    required this.delivery,
    required this.price,
    required this.date,
  });

  final IconData icon;
  final String destination;
  final String delivery;
  final String price;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 252,
      height: 216,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
          AppColors.accent500,
          AppColors.main600
          ],
          stops: [0.2, 1]
        )
      ),
    );
  }
}
