import 'package:flutter/material.dart';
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
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: RadialGradient(
                center: Alignment(0.5, 0),
                radius: 5,
                colors: _isPressed
                    ? [AppColors.purpleColor, AppColors.purpleColor]
                    : [AppColors.purpleColor, AppColors.pinkColor],
                stops: const [0, 1.0],
              ),
              boxShadow: [
                const BoxShadow(color: Color(0xFFFFACE4), blurRadius: 5),
                const BoxShadow(
                  color: Color(0xFF9375B6),
                  blurRadius: 8,
                  offset: const Offset(0, -1),
                ),
                BoxShadow(
                  color: _isPressed
                      ? const Color(0xFF000000).withOpacity(0.2)
                      : const Color(0xFF000000).withOpacity(0.4),
                  blurRadius: _isPressed ? 15 : 30,
                  offset: const Offset(0, 30),
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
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
                Text(widget.text, style: KtextStyles.bodyEmphasized),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
