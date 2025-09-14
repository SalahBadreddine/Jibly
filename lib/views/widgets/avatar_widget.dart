import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';

class AvatarWidget extends StatelessWidget {
  const AvatarWidget({super.key, required this.radius});

  final double radius;
  @override
  Widget build(BuildContext context) {
    // TODO: define the width of the border
    double width = radius - radius / 10; // temporarily the width is radius/10
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: radius,
          height: radius,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF1D173B),
            border: GradientBoxBorder(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.main500, AppColors.main500.withOpacity(0)],
              ),
            ),
          ),
        ),
        Container(
          width: width,
          height: width,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage("assets/images/avatar.jpg"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
