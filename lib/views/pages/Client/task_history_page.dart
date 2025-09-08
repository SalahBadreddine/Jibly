import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';

class TaskHistoryPage extends StatelessWidget {
  const TaskHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<List<String>> taskHistory = [
      ["Delivery", "Ben Aknoun", "Sidi Abdellah", "@express", "795.00"],
      ["Food", "el Mssid", "Moualimin", "@alloJiblii", "670.00"],
      ["Shop", "Kouba", "Sidi Yahia", "@deliver", "410.00"],
      ["Bill", "El Biar", "Alger", "@Ali delivery", "140.00"],
      ["Shop", "Bab Zouar", "Hydra", "@Mohammed", "1200.00"],
    ];
    return Stack(
      children: [
        Image.asset(
          "assets/images/dashboard_background.png",
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
          child: Container(color: AppColors.blurColor.withOpacity(0.6)),
        ),
        Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leadingWidth: 75,
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: ArrowBackWidget(),
            ),
            backgroundColor: Colors.transparent,
            title: Text("Task History", style: KtextStyles.dashboardHead),
            centerTitle: true,
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                spacing: 15,
                children: List.generate(
                  taskHistory.length,
                  (index) => Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [
                          AppColors.blackColor,
                          Color(0xFF2C2B6A).withOpacity(0.8),
                        ],
                        stops: [0.3, 1],
                      ),
                    ),
                    child: Column(
                      spacing: 3,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              taskHistory.elementAt(index)[0],
                              style: GoogleFonts.montserrat(
                                color: AppColors.whiteColor,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${taskHistory.elementAt(index)[4]} DA",
                              style: GoogleFonts.inter(
                                color: Color(0xFF81A3FF),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "from ${taskHistory.elementAt(index)[1]}",
                          style: KtextStyles.smalldescriptionBold,
                        ),
                        Text(
                          "to ${taskHistory.elementAt(index)[2]}",
                          style: KtextStyles.smalldescriptionBold,
                        ),
                        RichText(
                          text: TextSpan(
                            text: "with: ",
                            style: KtextStyles.smalldescriptionBold,
                            children: [
                              TextSpan(
                                text: taskHistory.elementAt(index)[3],
                                style: TextStyle(color: AppColors.accent500),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 127,
                              height: 23,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9),
                                border: GradientBoxBorder(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      AppColors.main500,
                                      AppColors.blackColor.withOpacity(0.6),
                                    ],
                                    stops: [0.32, 1],
                                  ),
                                  width: 1,
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    AppColors.main600,
                                    AppColors.main500.withOpacity(0.4),
                                  ],
                                  stops: [0.3, 1],
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      "Show Details",
                                      style: GoogleFonts.inter(
                                        color: AppColors.whiteColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [
                                              AppColors.whiteColor,
                                              AppColors.whiteColor.withOpacity(
                                                0,
                                              ),
                                            ],
                                            stops: [0.1, 1],
                                          ).createShader(bounds),
                                      child: Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
