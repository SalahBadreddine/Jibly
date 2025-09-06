import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/pages/signup_page.dart';
import 'package:jibly/views/widgets/hexacon_icon.dart';

class SelectRolePage extends StatelessWidget {
  const SelectRolePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/select_role_background.png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(color: AppColors.blurColor.withOpacity(0.6)),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: 20),
                  Text("Jibly", style: KtextStyles.head),
                  Column(
                    children: [
                      Text("Select your role ?", style: KtextStyles.subtitle),
                      SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // here
                          Column(
                            children: [
                              HexagonIcon(icon: Icons.shopping_cart_outlined),
                              SizedBox(height: 20),
                              Text("Delivery", style: KtextStyles.roleText),
                            ],
                          ),
                          Column(
                            children: [
                              HexagonIcon(icon: Icons.group_outlined),
                              SizedBox(height: 20),
                              Text("Customer", style: KtextStyles.roleText),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 110,
                          height: 38,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return SignupPage();
                                    },
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(10),
                              splashColor: const Color(
                                0xFFC977D6,
                              ).withOpacity(0.5),
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xFFFF3CD4),
                                        width: 0.5,
                                      ),
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomRight,
                                        end: Alignment.topLeft,
                                        colors: [
                                          Color(0xFF602EA6).withOpacity(0.3),
                                          Color(0xFFC977D6),
                                        ],
                                        stops: [0.0, 1.0],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(
                                            0xFFC977D6,
                                          ).withOpacity(0.4),
                                          spreadRadius: 0,
                                          blurRadius: 10,
                                          offset: Offset(-5, -2),
                                        ),
                                        BoxShadow(
                                          color: const Color(
                                            0xFF000000,
                                          ).withOpacity(0.4),
                                          spreadRadius: 1,
                                          blurRadius: 10,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Button Text
                                  Center(
                                    child: Text(
                                      "next ->",
                                      style: KtextStyles.bodyEmphasized,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
