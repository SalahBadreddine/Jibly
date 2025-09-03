import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';

class ButtonWidget extends StatefulWidget {
  const ButtonWidget({super.key, required this.onPressed});

  final VoidCallback onPressed;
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
      child: SizedBox(
        height: 39,
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: RadialGradient(
                  center: Alignment(0.4, -0.4),
                  radius: 3.5,
                  colors: _isPressed
                      // animation to be changed
                      ? [AppColors.purpleColor, AppColors.purpleColor]
                      : [AppColors.purpleColor, AppColors.pinkColor],
                  stops: [0, 1.0],
                ),
                boxShadow: [
                  const BoxShadow(
                    color: Color(0xFFFFACE4),
                    spreadRadius: 0,
                    blurRadius: 5,
                    offset: Offset(0, 0),
                  ),
                  const BoxShadow(
                    color: Color(0xFF9375B6),
                    spreadRadius: -1,
                    blurRadius: 8,
                    offset: Offset(0, 0),
                  ),
                  BoxShadow(
                    color: _isPressed
                        ? Color(0xFF000000).withOpacity(0.2)
                        : Color(0xFF000000).withOpacity(0.4),
                    spreadRadius: 1,
                    blurRadius: _isPressed ? 15 : 30,
                    offset: const Offset(0, 30),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFFEC8F1).withOpacity(1),
                    const Color(0xFFFEC8F1).withOpacity(0),
                  ],
                  stops: const [0.0, 0.4],
                ),
              ),
            ),
            Center(
              child: Text(
                "Get Started ->",
                style: KtextStyles.buttonText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
