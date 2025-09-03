import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';

class HexagonIcon extends StatelessWidget {
  const HexagonIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HexagonPainter(),
      child: SizedBox(
        width: 85,
        height: 85,
        child: Center(
          child: Icon(
            icon, // to be replaced with svg icon
            color: Colors.white,
            size: 36,
          ),
        ),
      ),
    );
  }
}

class _HexagonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.purpleColor, AppColors.pinkColor],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final Paint borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..shader = const LinearGradient(
        colors: [Color(0xFFBB33FF), Color(0xFFEE77FF)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8); // glow effect

    final Path hexagon = Path();
    final double w = size.width;
    final double h = size.height;

    hexagon.moveTo(w * 0.5, 0);
    hexagon.lineTo(w, h * 0.25);
    hexagon.lineTo(w, h * 0.75);
    hexagon.lineTo(w * 0.5, h);
    hexagon.lineTo(0, h * 0.75);
    hexagon.lineTo(0, h * 0.25);
    hexagon.close();

    canvas.drawPath(hexagon, paint);

    canvas.drawPath(hexagon, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
