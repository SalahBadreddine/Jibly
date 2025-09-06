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
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(10),
      child: Stack(
        children: [
          Container(
            width: 252,
            height: 160,
            decoration: BoxDecoration(
              color: AppColors.blackColor.withOpacity(0.25),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.whiteColor.withOpacity(0.2),
                width: 1,
              ),
              boxShadow: [
                // drop
                BoxShadow(
                  color: AppColors.blackColor.withOpacity(0.15),
                  blurRadius: 20,
                  offset: Offset(0, 20),
                  spreadRadius: 0,
                ),
              ],
            ),
          ),
          Positioned(
            right: -100,
            top: -180,
            child: Container(
              width: 145,
              height: 151,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent500,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.yellowDashboard.withOpacity(1),
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 12),
            child: IntrinsicWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // I was obliged to use SizedBox instead of spaceBetween to not mess up the Stack layout
                  Row(
                    children: [
                      Icon(icon, color: AppColors.main500, size: 40),
                      SizedBox(width: 100),
                      Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 75,
                                height: 21,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColors.whiteColor.withOpacity(
                                      0.1,
                                    ),
                                    width: 1,
                                  ),
                                  gradient: RadialGradient(
                                    radius: 10,
                                    center: Alignment(0, 0),
                                    colors: [
                                      Color(0xFF2737CF).withOpacity(0),
                                      Color(0xFF2670E9),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFBDACFF),
                                      blurRadius: 1,
                                    ),
                                    BoxShadow(
                                      color: Color(0xFF7587B6),
                                      blurRadius: 8,
                                      offset: Offset(0, -1),
                                    ),
                                    BoxShadow(
                                      color: Color(0xFF000000).withOpacity(0.1),
                                      blurRadius: 10,
                                      offset: Offset(0, 10),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 75,
                                height: 21,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF2670E9),
                                      Color(0xFF2737CF).withOpacity(0.5),
                                    ],
                                    stops: [0, 0.8],
                                  ),
                                ),
                              ),
                              Center(
                                child: Row(
                                  children: [
                                    Text(
                                      "Transit",
                                      style: GoogleFonts.inter(
                                        color: AppColors.whiteColor,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Icon(
                                      Icons.shopping_cart_outlined,
                                      color: AppColors.accent500,
                                      size: 12,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(date, style: KtextStyles.dateStyle),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  // on going task card: title text style
                  Text(
                    "From",
                    style: GoogleFonts.montserrat(
                      color: AppColors.whiteColor,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // on going task card: subtitle text style
                  Text(
                    destination,
                    style: GoogleFonts.montserrat(
                      color: AppColors.translucentWhite,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: "with: ",
                      style: GoogleFonts.montserrat(
                        color: AppColors.translucentWhite,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: delivery,
                          style: TextStyle(color: AppColors.accent500),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "\$$price",
                        style: GoogleFonts.inter(
                          color: Color(0xFF81A3FF),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 50),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 125,
                            height: 23,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              border: Border(
                                top: BorderSide(
                                  color: AppColors.main500,
                                  width: 2,
                                ),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [AppColors.main600, AppColors.main500],
                                stops: [0.9, 1],
                              ),
                            ),
                          ),
                          Container(
                            width: 125,
                            height: 23,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  AppColors.blackColor.withOpacity(0.2),
                                ],
                                stops: [0.48, 0.49],
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              "View details ->",
                              style: GoogleFonts.inter(
                                color: AppColors.whiteColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
