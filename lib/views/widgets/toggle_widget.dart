import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';

class ToggleWidget extends StatelessWidget {
  const ToggleWidget({super.key, required this.isToggled});

  final bool isToggled;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: isToggled ? Alignment.centerRight : Alignment.centerLeft,
      children: [
        Container(
          width: 40,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Color(0xFF201C46), Color(0xFF081029)],
              stops: [0.12, 1],
            ),
          ),
        ),
        Stack(
          children: [
            Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.main500,
                    AppColors.main600,
                    AppColors.main700.withOpacity(0),
                  ],
                  stops: [0, 0.5, 1],
                ),
              ),
            ),
            Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.whiteColor.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
