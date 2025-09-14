import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/Client/edit_profile_page.dart';
import 'package:jibly/views/pages/Client/language_page.dart';
import 'package:jibly/views/pages/Client/privacy_policy_page.dart';
import 'package:jibly/views/pages/Client/task_history_page.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/settings_card_widget.dart';
import 'package:jibly/views/widgets/toggle_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool notifToggle = false;
  bool darkToggle = true;
  @override
  Widget build(BuildContext context) {
    List<List<dynamic>> settings1 = [
      [
        Icons.notification_add,
        "Notifications",
        GestureDetector(
          onTap: () => setState(() {
            notifToggle = !notifToggle;
          }),
          child: ToggleWidget(isToggled: notifToggle),
        ),
      ],
      [
        Icons.dark_mode_outlined,
        "Dark Mode",
        GestureDetector(
          onTap: () => setState(() {
            darkToggle = !darkToggle;
          }),
          child: ToggleWidget(isToggled: darkToggle),
        ),
      ],
      [
        Icons.language_outlined,
        "Language",
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LanguagePage()),
          ),
          child: Row(
            children: [
              Text(
                "English",
                style: GoogleFonts.poppins(
                  color: AppColors.whiteColor,
                  fontSize: 12,
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.whiteColor,
                size: 14,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ],
      [
        Icons.history_outlined,
        "Task History",
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TaskHistoryPage()),
          ),
          child: Icon(
            Icons.arrow_forward_ios,
            color: AppColors.whiteColor,
            size: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ];

    List<List<dynamic>> settings2 = [
      [
        Icons.help,
        "Help & Support",
        Icon(
          Icons.arrow_forward_ios,
          color: AppColors.whiteColor,
          size: 14,
          fontWeight: FontWeight.bold,
        ),
      ],
      [
        Icons.privacy_tip,
        "Privacy Policy",
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()),
          ),
          child: Icon(
            Icons.arrow_forward_ios,
            color: AppColors.whiteColor,
            size: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
      [
        Icons.contact_page,
        "Contact Us",
        Icon(
          Icons.arrow_forward_ios,
          color: AppColors.whiteColor,
          size: 14,
          fontWeight: FontWeight.bold,
        ),
      ],
      [
        Icons.star_border_outlined,
        "Rate App",
        Icon(
          Icons.arrow_forward_ios,
          color: AppColors.whiteColor,
          size: 14,
          fontWeight: FontWeight.bold,
        ),
      ],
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
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            leadingWidth: 75,
            leading: Padding(
              padding: EdgeInsets.only(left: 20),
              child: ArrowBackWidget(),
            ),
            centerTitle: false,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [AppColors.main500, AppColors.main700],
                              stops: [0, 1],
                            ),
                          ),
                        ),
                        Container(
                          width: 98,
                          height: 98,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF1D173B),
                          ),
                        ),
                        Container(
                          width: 94,
                          height: 94,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/images/avatar.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditProfilePage(),
                              ),
                            ),
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  radius: 5,
                                  center: Alignment(0, 4),
                                  colors: [
                                    AppColors.main600,
                                    AppColors.main500,
                                  ],
                                ),
                                border: Border.all(
                                  color: AppColors.whiteColor.withOpacity(0.2),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 250, 0, 166),
                                    blurRadius: 5,
                                    spreadRadius: -2,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.mode_edit_sharp,
                                color: AppColors.whiteColor,
                                size: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text("Mohammed Amine", style: KtextStyles.dashboardHead),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(60),
                          topRight: Radius.circular(60),
                        ),
                        color: Color(0xFF0B111A).withOpacity(0.4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Column(
                          children: [
                            SettingsCardWidget(settings: settings1),
                            SizedBox(height: 20),
                            SettingsCardWidget(settings: settings2),
                            SizedBox(height: 40),
                            SettingsCardWidget(
                              settings: [
                                [
                                  Icons.logout_outlined,
                                  "Logout",
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    color: AppColors.textError,
                                    size: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ],
                              logout: true,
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
      ],
    );
  }
}
