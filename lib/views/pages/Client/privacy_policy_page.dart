import 'dart:ui';

import 'package:faker/faker.dart' hide Image;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';

final faker = Faker();

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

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
            automaticallyImplyLeading: false,
            leadingWidth: 75,
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: ArrowBackWidget(),
            ),
            backgroundColor: Colors.transparent,
            title: Text("Privacy Policy", style: KtextStyles.dashboardHead),
            centerTitle: true,
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "1. Types data we collect",
                    style: KtextStyles.dashboardHead,
                  ),
                  SizedBox(height: 10),
                  Text(
                    faker.lorem.words(100).join(' '),
                    style: GoogleFonts.roboto(
                      color: AppColors.whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "2. Use of your personal data",
                    style: KtextStyles.dashboardHead,
                  ),
                  SizedBox(height: 10),
                  Text(
                    faker.lorem.words(100).join(' '),
                    style: GoogleFonts.roboto(
                      color: AppColors.whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "3. Disclosure of your personal data",
                    style: KtextStyles.dashboardHead,
                  ),
                  SizedBox(height: 10),
                  Text(
                    faker.lorem.words(100).join(' '),
                    style: GoogleFonts.roboto(
                      color: AppColors.whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
