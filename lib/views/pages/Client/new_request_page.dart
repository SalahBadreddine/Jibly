import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/Client/location_page.dart';
import 'package:jibly/views/pages/Client/task_page.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';

class NewRequestPage extends StatefulWidget {
  const NewRequestPage({super.key});

  @override
  State<NewRequestPage> createState() => _NewRequestPageState();
}

class _NewRequestPageState extends State<NewRequestPage> {
  int selectedPage = 0;
  List<String> pageTitle = ["Task", "Location", "Confirmation"];
  List<Widget> page = [TaskPage(), LocationPage(), LocationPage()];
  @override
  Widget build(BuildContext context) {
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
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                ArrowBackWidget(),
                SizedBox(width: 10),
                Text("New Request", style: KtextStyles.dashboardHead),
              ],
            ),
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stepper
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: AppColors.purplefillColor,
                      border: Border.all(color: Color(0xFF1C0B31), width: 1),
                    ),
                    child: Row(
                      children: List.generate(
                        3,
                        (index) => Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() {
                              selectedPage = index;
                            }),
                            child: Container(
                              // padding to be precised later
                              height: 48,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                gradient: selectedPage == index
                                    ? RadialGradient(
                                        radius: 1.5,
                                        center: Alignment(-0.4, 0.2),
                                        colors: [
                                          Color(0xFF541095),
                                          AppColors.main500,
                                        ],
                                        stops: [0, 1],
                                      )
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  pageTitle.elementAt(index),
                                  style: GoogleFonts.inter(
                                    color: AppColors.whiteColor,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Page
                  page.elementAt(selectedPage),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
