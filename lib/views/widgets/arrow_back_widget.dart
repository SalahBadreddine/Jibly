import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';

class ArrowBackWidget extends StatelessWidget {
  const ArrowBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.transparent,
          // will be adjusted later (spalsh color, color ...)
          child: InkWell(
            onTap: () => Navigator.pop(context),
            splashColor: AppColors.whiteColor.withOpacity(0.1),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.whiteColor.withOpacity(0.01),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.whiteColor.withOpacity(0.07),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 5.0), // can be adjusted later
                child: Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.whiteColor,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
