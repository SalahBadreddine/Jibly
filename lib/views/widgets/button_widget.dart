import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';

class ButtonWidget extends StatefulWidget {
  const ButtonWidget({super.key, required this.text, required this.onPressed});

  final VoidCallback onPressed;
  final String text;

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: GradientBoxBorder(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.whiteColor.withOpacity(0.2),
                    AppColors.whiteColor.withOpacity(0),
                  ],
                ),
                width: 1,
              ),
              gradient: RadialGradient(
                radius: 5,
                colors: _isPressed
                    ? [AppColors.main600, AppColors.main500]
                    : [AppColors.main500, AppColors.main600],
                stops: [0, 0.8],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFCC75DB),
                  blurRadius: 30,
                  spreadRadius: 0,
                  offset: Offset(0, -10),
                ),
              ],
            ),
            child: Center(
              child: Text(widget.text, style: KtextStyles.bodyEmphasized),
            ),
          ),
        ],
      ),
    );
  }
}
