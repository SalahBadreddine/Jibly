import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/avatar_widget.dart';

//TODO: enhance this card, make it more responsive, not satisfied ...

class DashboardTaskCardWidget extends StatelessWidget {
  const DashboardTaskCardWidget({
    super.key,
    required this.icon,
    required this.servicetype,
    required this.destination1,
    required this.destination2,
    required this.delivery,
    required this.price,
    required this.time,
  });

  final IconData icon;
  final String servicetype;
  final String destination1;
  final String destination2;
  final String delivery;
  final double price;
  final String time;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(10),
      child: Stack(
        children: [
          Container(
            width: 273,
            height: 237,
            decoration: BoxDecoration(
              color: AppColors.blackColor.withOpacity(0.4),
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
            right: -150,
            top: -120,
            child: Container(
              width: 145,
              height: 151,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent500,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent500,
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: -150,
            bottom: -120,
            child: Container(
              width: 145,
              height: 151,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.main500,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.main500,
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 10,
            bottom: 10,
            left: 10,
            right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(icon, size: 40, color: AppColors.main500),
                    // TODO: improve the gradient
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
                            Color(0xFF2737CF).withOpacity(0.5),
                            Color(0xFF2670E9),
                          ],
                          stops: [0, 0.2, 0.8, 1],
                        ),
                        border: GradientBoxBorder(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: [
                              Color.fromARGB(255, 9, 30, 222),
                              Color.fromARGB(255, 9, 30, 222).withOpacity(0),
                            ],
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Transit",
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.send,
                            size: 12,
                            color: AppColors.accent500,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text(servicetype, style: KtextStyles.b2MD),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Container(
                    height: 84,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF111018).withOpacity(0.2),
                          Color(0xFF111018).withOpacity(0.5),
                        ],
                      ),
                      border: GradientBoxBorder(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            AppColors.accent500,
                            AppColors.accent500.withOpacity(0.5),
                            AppColors.accent500.withOpacity(0),
                          ],
                          stops: [0, 0.3, 1],
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            AvatarWidget(radius: 25),
                            SizedBox(width: 5),
                            Text(
                              delivery,
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              destination1,
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            // TODO: change the icon
                            ShaderMask(
                              shaderCallback: (bounds) => RadialGradient(
                                colors: [AppColors.main300, AppColors.main500],
                                radius: 0.5,
                              ).createShader(bounds),
                              child: Icon(
                                FontAwesomeIcons.rightLeft,
                                size: 15,
                                color: AppColors.whiteColor,
                              ),
                            ),
                            Text(
                              destination2,
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF111018).withOpacity(0.2),
                        Color(0xFF111018).withOpacity(0.5),
                      ],
                    ),
                    border: GradientBoxBorder(
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [
                          AppColors.accent500,
                          AppColors.accent500.withOpacity(0.5),
                          AppColors.accent500.withOpacity(0),
                        ],
                        stops: [0, 0.3, 1],
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${price.toString()} DA",
                          style: TextStyle(
                            color: AppColors.main300,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          time,
                          style: TextStyle(
                            color: AppColors.neutral300,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
