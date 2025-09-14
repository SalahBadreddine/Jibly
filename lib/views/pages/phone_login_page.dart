import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/authentication_options_widget.dart';
import 'package:jibly/views/widgets/authentication_textfield_widget.dart';
import 'package:jibly/views/widgets/button_widget.dart';

class PhoneLoginPage extends StatefulWidget {
  const PhoneLoginPage({super.key});

  @override
  State<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends State<PhoneLoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/signup_background.png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(color: AppColors.blurColor.withOpacity(0.5)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ArrowBackWidget(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Enter your mobile number",
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Container(
                            width: 100,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.whiteColor.withOpacity(0),
                                  AppColors.whiteColor.withOpacity(0.1),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: [0, 1],
                              ),
                              border: GradientBoxBorder(
                                gradient: RadialGradient(
                                  radius: 2,
                                  colors: [
                                    AppColors.main500,
                                    AppColors.main500.withOpacity(0),
                                  ],
                                ),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Image.asset(
                                  "assets/images/algeria_flag.png",
                                  width: 39,
                                  height: 26,
                                ),
                                Icon(
                                  Icons.expand_more,
                                  color: AppColors.whiteColor,
                                  size: 25,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: AuthenticationTextfieldWidget(
                              title: "",
                              hintText: "+213 ",
                              hasTitle: false,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 25),
                      ButtonWidget(text: "Continue >", onPressed: () {}),
                      SizedBox(height: 30,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: Container(
                              height: 0.5,
                              color: AppColors.whiteColor.withOpacity(0.2),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "or",
                            style: TextStyle(
                              color: AppColors.translucentWhite,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 0.5,
                              color: AppColors.whiteColor.withOpacity(0.2),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 100), // ig keeping fixed distance is better 
                      Column(
                        spacing: 20,
                        children: [
                          AuthenticationOptionsWidget(
                            onPressed: () {},
                            text: "Continue with Google",
                            image: "assets/images/google_logo.png",
                          ),
                          AuthenticationOptionsWidget(
                            onPressed: () {},
                            text: "Continue with Facebook",
                            image: "assets/images/facebook_logo.png",
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(), // to center the previous layout
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
