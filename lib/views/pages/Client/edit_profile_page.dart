import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/button_widget.dart';
import 'package:jibly/views/widgets/edit_profile_textfield_widget.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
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
            backgroundColor: Colors.transparent,
            title: Stack(
              alignment: Alignment.center,
              children: [
                Text("Edit Profile", style: KtextStyles.dashboardHead),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: ArrowBackWidget(),
                ),
              ],
            ),
            centerTitle: true,
          ),
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Full name",
                      initialValue: "Salah Badreddine",
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Nick name",
                      initialValue: "salah_badd",
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Label",
                      initialValue: "salah@gmail.com",
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Phone number",
                      initialValue: "0672186755",
                      leading: Container(
                        width: 33,
                        height: 25,
                        margin: EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: AssetImage("assets/images/algeria_flag.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Country",
                      initialValue: "Algeria",
                      fixedWidth: true,
                      trailing: Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.darkgray4,
                        size: 30,
                      ),
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Address",
                      initialValue: "Ben Aknoun, Algiers, Algeria",
                    ),
                    SizedBox(height: 25),
                    EditProfileTextfieldWidget(
                      title: "Genre",
                      initialValue: "Male",
                      fixedWidth: true,
                      trailing: Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.darkgray4,
                        size: 30,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: ButtonWidget(text: "Save", onPressed: () {}),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
