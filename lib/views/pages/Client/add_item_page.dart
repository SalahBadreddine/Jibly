import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/arrow_back_widget.dart';

class AddItemPage extends StatefulWidget {
  const AddItemPage({super.key});

  @override
  State<AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  List<String> categories = ["All", "Grocery", "Vegetables", "Shoes", "Drink"];
  int selectedCategory = 0;
  List<List<dynamic>> famousItems = [
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Lait Soumam",
      "assets/images/soumam.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["200ml", "1L"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
    [
      "Margarine la belle",
      "assets/images/labelle.png",
      "Smooth and creamy margarine, perfect for baking, cooking, or spreading.",
      ["250g", "500g", "1000g"],
    ],
  ];

  Widget _buildDraggableSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.12,
      minChildSize: 0.12,
      maxChildSize: 0.85,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Color(0xFF0B111A).withOpacity(1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(60.0),
              topRight: Radius.circular(60.0),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 105,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.accent600,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                  ),
                  SizedBox(height: 10),
                  // TODO: need to fix this later, cause draggable sheet is not in scaffold so it doesnt inherit the theme ...
                  Text(
                    "Customize your item",
                    style: TextStyle(
                      color: AppColors.main300,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      inherit: false,
                      fontFamily: "Futura",
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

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
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: Stack(
              alignment: Alignment.center,
              children: [
                Text("Your item", style: KtextStyles.dashboardHead),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: ArrowBackWidget(),
                ),
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.fromLTRB(
              20.0,
              20.0,
              20.0,
              20.0 + bottomPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.blackColor.withOpacity(0.8),
                    border: GradientBoxBorder(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.accent500,
                          AppColors.whiteColor.withOpacity(0),
                        ],
                        stops: const [0, 1],
                      ),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/search_icon.png",
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            hintText: "Popular Item’s name",
                            hintStyle: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 30,
                    children: List.generate(
                      categories.length,
                      (index) => GestureDetector(
                        onTap: () => setState(() {
                          selectedCategory = index;
                        }),
                        child: Text(
                          categories.elementAt(index),
                          style: TextStyle(
                            color: index == selectedCategory
                                ? AppColors.accent600
                                : AppColors.whiteColor,
                            fontSize: index == selectedCategory ? 20 : 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.45,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      mainAxisExtent: 140,
                    ),
                    itemCount: famousItems.length,
                    itemBuilder: (context, index) => Container(
                      width: 180,
                      padding: const EdgeInsets.only(
                        right: 5,
                        left: 5,
                        bottom: 15,
                        top: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.blackColor.withOpacity(0.8),
                        border: GradientBoxBorder(
                          gradient: LinearGradient(
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                            colors: [
                              AppColors.accent600,
                              AppColors.accent600.withOpacity(0),
                            ],
                          ),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  famousItems.elementAt(index)[0],
                                  style: const TextStyle(
                                    color: Color(0xFFD2CDD3),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Image.asset(
                                famousItems.elementAt(index)[1],
                                height: 69,
                                width: 69,
                              ),
                            ],
                          ),
                          Text(
                            famousItems.elementAt(index)[2],
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 8,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            spacing: 10,
                            children: List.generate(
                              famousItems.elementAt(index)[3].length,
                              (subIndex) => Container(
                                width: 40,
                                height: 17,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  gradient: RadialGradient(
                                    radius: 1,
                                    colors: [
                                      AppColors.main500,
                                      AppColors.main600,
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    famousItems.elementAt(index)[3][subIndex],
                                    style: TextStyle(
                                      color: AppColors.accent600,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  "Didn’t find your item ?",
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
        _buildDraggableSheet(),
      ],
    );
  }
}
