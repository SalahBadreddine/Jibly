import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/Client/new_request_page.dart';
import 'package:jibly/views/pages/Client/profile_page.dart';
import 'package:jibly/views/widgets/dashboard_task_card_widget.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  // to be changed later
  static const List<List<dynamic>> services = [
    [FontAwesomeIcons.truckFast, "Request Delivery"],
    [FontAwesomeIcons.receipt, "Pay Your Bill"],
    [FontAwesomeIcons.listCheck, "Custom errand"],
    [FontAwesomeIcons.listCheck, "Custom errand"],
  ];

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
            toolbarHeight: 80,
            backgroundColor: Colors.transparent,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  // to be adjusted later
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF1D173B),
                          border: Border.all(
                            color: AppColors.whiteColor.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage())),
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/images/avatar.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hi Mohammed", style: KtextStyles.dashboardHead),
                    Text(
                      "RPMM+P5F, بسكرة, Algeria",
                      style: GoogleFonts.montserratAlternates(
                        color: AppColors.translucentWhite,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            centerTitle: false,
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
              right: 20,
              top: 60,
              bottom: 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 21,
                    ),
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NewRequestPage())),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Stack(
                          children: [
                            Container(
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
                              top: -50,
                              child: Container(
                                width: 145,
                                height: 151,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.main500,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.main500.withOpacity(1),
                                      blurRadius: 120,
                                      spreadRadius: 50,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    services.elementAt(index)[0],
                                    color: AppColors.main500,
                                    size: 60,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    services.elementAt(index)[1],
                                    style: KtextStyles.cardTitle,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("On going Tasks", style: KtextStyles.dashboardHead),
                  SizedBox(height: 10),
                  DashboardTaskCardWidget(
                    icon: services.elementAt(0)[0],
                    destination: "Ben Aknoun",
                    delivery: "@delivery",
                    price: "16.00",
                    date: "06/09/2025",
                  ),
                  SizedBox(height: 10), // we may add a divider
                  DashboardTaskCardWidget(
                    icon: services.elementAt(1)[0],
                    destination: "Staoueli",
                    delivery: "@express@agency.dz",
                    price: "27.00",
                    date: "06/09/2025",
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
