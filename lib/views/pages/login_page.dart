import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/Client/dashboard_page.dart';
import 'package:jibly/views/pages/phone_login_page.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/authentication_options_widget.dart';
import 'package:jibly/views/widgets/authentication_textfield_widget.dart';
import 'package:jibly/views/widgets/button_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/images/signup_background.png", fit: BoxFit.cover, width: double.infinity,
            height: double.infinity,),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(color: AppColors.blurColor.withOpacity(0.5)),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ArrowBackWidget(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Log in", style: KtextStyles.head),
                        Text(
                          "Welcome back",
                          style: TextStyle(
                            color: AppColors.whiteColor.withOpacity(0.6),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 30),
                        AuthenticationTextfieldWidget(
                          title: "Email address",
                          hintText: "Email@mail.com",
                          isUnderlined: true,
                        ),
                        SizedBox(height: 10),
                        AuthenticationTextfieldWidget(
                          title: "Password",
                          hintText: "******",
                        ),
                        SizedBox(height: 50),
                        ButtonWidget(
                          text: "Log In",
                          // temporarily access to dashboard
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => DashboardPage()),
                              (Route<dynamic> route) => false, 
                            );
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 50,),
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
                    SizedBox(height: 50,),
                    Column(
                      spacing: 20,
                      children: [
                        AuthenticationOptionsWidget(
                          onPressed: () {},
                          text: "Continue with Google",
                          image: "assets/images/google_logo.png",
                        ),
                        AuthenticationOptionsWidget(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const PhoneLoginPage(),)),
                          text: "Continue with Phone",
                          image: "assets/images/phone.png",
                          isBold: true,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
