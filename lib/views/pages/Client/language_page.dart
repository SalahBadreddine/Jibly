import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/selection_widget.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  List<String> languages = ["Arabic", "French", "English"];
  int selectedLanguage = 2;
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
            title: Text("Languages", style: KtextStyles.dashboardHead),
            centerTitle: true,
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 40),
            child: Column(
              children: [
                SizedBox(height: 20),
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        languages.elementAt(index),
                        style: GoogleFonts.inter(
                          color: AppColors.whiteColor,
                          fontSize: 20,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() {
                          selectedLanguage = index;
                        }),
                        child: SelectionWidget(
                          isSelected: selectedLanguage == index,
                        ),
                      ),
                    ],
                  ),
                  separatorBuilder: (context, index) => Container(
                    height: 1,
                    margin: EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 190,
                        colors: [
                          AppColors.whiteColor.withOpacity(0.8),
                          AppColors.whiteColor.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                  itemCount: languages.length,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
