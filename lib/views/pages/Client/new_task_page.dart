import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';
import 'package:jibly/views/widgets/button_widget.dart';

class NewTaskPage extends StatefulWidget {
  const NewTaskPage({super.key});

  @override
  State<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends State<NewTaskPage> {
  int selected_page = 0;
  int selected_task = 0;
  int selectedPaymentMethod = 0;
  List<String> pageTitle = ["Task", "Location", "Confirmation"];
  List<List<String>> taskTypes = [
    ["assets/images/scooter.png", "Delivery"],
    ["assets/images/burger.png", "Food"],
    ["assets/images/shopping_bag.png", "Shopping"],
    ["assets/images/bill.png", "Pay Bill"],
  ];
  List<String> paymentMethods = ["Cash on delivery", "EDAHABIA Card"];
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
                              selected_page = index;
                            }),
                            child: Container(
                              // padding to be precised later
                              height: 48,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                gradient: selected_page == index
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
                  // title
                  SizedBox(height: 20),
                  Text("Task type", style: KtextStyles.dashboardHead),
                  SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      children: List.generate(
                        4,
                        (index) => GestureDetector(
                          onTap: () => setState(() {
                            selected_task = index;
                          }),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: selected_task == index
                                // not satisfied by the color, to be adjusted later
                                ? BoxDecoration(
                                    color: Color(0xFF7B2CBF).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: AppColors.whiteColor.withOpacity(
                                        0.15,
                                      ),
                                      width: 2,
                                    ),
                                  )
                                : BoxDecoration(
                                    color: AppColors.blackColor.withOpacity(
                                      0.7,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: AppColors.whiteColor.withOpacity(
                                        0.25,
                                      ),
                                      width: 1,
                                    ),
                                  ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        taskTypes.elementAt(index)[0],
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  taskTypes.elementAt(index)[1],
                                  style: GoogleFonts.montserrat(
                                    color: AppColors.whiteColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Your items", style: KtextStyles.dashboardHead),
                      Text("See menu", style: KtextStyles.dashboardHead),
                    ],
                  ),
                  SizedBox(height: 20),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.blackColor.withOpacity(0.7),
                          border: Border.all(
                            color: AppColors.whiteColor.withOpacity(0.1),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "2",
                            style: GoogleFonts.inter(
                              color: AppColors.whiteColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        "Grillade, Signature Dz",
                        style: KtextStyles.bodyEmphasized,
                      ),
                      trailing: Text("\$32.00", style: KtextStyles.bodyRegular),
                    ),
                    separatorBuilder: (context, index) => Container(
                      width: double.infinity,
                      height: 1,
                      decoration: BoxDecoration(
                        // to be adjusted
                        gradient: RadialGradient(
                          radius: 150,
                          colors: [
                            AppColors.whiteColor.withOpacity(0.2),
                            AppColors.whiteColor.withOpacity(0),
                          ],
                          stops: [0, 1],
                        ),
                      ),
                    ),
                    itemCount: 2,
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: 117,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.blackColor.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(10),
                      // TODO: I'll create this const border styling once adjusted
                      border: Border.all(
                        color: AppColors.whiteColor.withOpacity(0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        // drop
                        BoxShadow(
                          color: AppColors.blackColor.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 10),
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.add, color: AppColors.whiteColor, size: 18),
                        Text("Add items", style: KtextStyles.fontNoteMedium),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("Payment Methods", style: KtextStyles.dashboardHead),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      paymentMethods.length,
                      (index) => Row(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() {
                              selectedPaymentMethod = index;
                            }),
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: selectedPaymentMethod == index
                                  ? BoxDecoration(
                                      color: AppColors.blackColor.withOpacity(
                                        0.7,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.whiteColor.withOpacity(
                                          0.2,
                                        ),
                                        width: 2,
                                      ),
                                    )
                                  : BoxDecoration(
                                      color: AppColors.blackColor.withOpacity(
                                        0.2,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.whiteColor.withOpacity(
                                          0.2,
                                        ),
                                        width: 2,
                                      ),
                                    ),
                              child: selectedPaymentMethod == index
                                  ? Center(
                                      child: Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            3.2,
                                          ),
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              AppColors.main500,
                                              Color(0xFF391559),
                                            ],
                                            stops: [0, 1],
                                          ),
                                          boxShadow: [
                                            // TODO: adjust the shadow
                                            BoxShadow(
                                              color: Color(
                                                0xFF497BFF,
                                              ).withOpacity(0.7),
                                              blurRadius: 16,
                                              offset: Offset(0, 0),
                                              spreadRadius: 0,
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            paymentMethods.elementAt(index),
                            style: GoogleFonts.inter(
                              color: Color(0xFFD2CDD3),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // to be adjusted later
                  SizedBox(height: 50),
                  ButtonWidget(text: "Continue", onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
