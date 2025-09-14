import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/login_page.dart';
import 'package:jibly/views/pages/phone_login_page.dart';
import 'package:jibly/views/widgets/authentication_options_widget.dart';
import 'package:jibly/views/widgets/authentication_textfield_widget.dart';
import 'package:jibly/views/widgets/button_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Sign up", style: KtextStyles.head),
                    Text(
                      "Sign up now!",
                      style: GoogleFonts.montserrat(
                        color: AppColors.whiteColor.withOpacity(0.6),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
                    AuthenticationTextfieldWidget(
                      title: "Full name",
                      hintText: "Enter your full name",
                    ),
                    SizedBox(height: 10),
                    AuthenticationTextfieldWidget(
                      title: "Email address",
                      hintText: "Email@mail.com",
                    ),
                    SizedBox(height: 10),
                    AuthenticationTextfieldWidget(
                      title: "Password",
                      hintText: "******",
                    ),
                    SizedBox(height: 10),
                    AuthenticationTextfieldWidget(
                      title: "Confirm passowrd",
                      hintText: "******",
                    ),
                    SizedBox(height: 25),
                    ButtonWidget(text: "Sign Up", onPressed: () {}),
                    SizedBox(height: 15),
                    Text(
                      "By clicking on Sign up, you agree to our Terms of service and Privacy policy.",
                      style: KtextStyles.smalldescription,
                      textAlign: TextAlign.center,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Are you registered?",
                          style: KtextStyles.smalldescription,
                        ),
                        SizedBox(width: 3),
                        TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            minimumSize: Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Log in",
                            style: GoogleFonts.inter(
                              color: AppColors.accent500,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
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
                    SizedBox(height: 5),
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
                    )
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
