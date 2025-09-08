import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';

class SelectionWidget extends StatelessWidget {
  const SelectionWidget({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: isSelected
          ? BoxDecoration(
              color: AppColors.blackColor.withOpacity(0.7),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.whiteColor.withOpacity(0.2),
                width: 2,
              ),
            )
          : BoxDecoration(
              color: AppColors.blackColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.whiteColor.withOpacity(0.2),
                width: 2,
              ),
            ),
      child: isSelected
          ? Center(
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3.2),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.main500, Color(0xFF391559)],
                    stops: [0, 1],
                  ),
                  boxShadow: [
                    // TODO: adjust the shadow
                    BoxShadow(
                      color: Color(0xFF497BFF).withOpacity(0.7),
                      blurRadius: 16,
                      offset: Offset(0, 0),
                      spreadRadius: 0,
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
