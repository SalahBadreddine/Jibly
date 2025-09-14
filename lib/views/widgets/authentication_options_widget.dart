import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthenticationOptionsWidget extends StatelessWidget {
  const AuthenticationOptionsWidget({
    super.key,
    required this.text,
    required this.image,
    required this.onPressed,
    this.isBold = false,
  });

  final String text;
  final String image;
  final VoidCallback onPressed;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE0EFF6), Color(0xFFEBFCF8)],
            stops: [0, 1],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF93E7DD).withOpacity(0.3),
              offset: Offset(0, 20),
              blurRadius: 40,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image, height: 24, width: 24, fit: BoxFit.cover),
            SizedBox(width: 10),
            Text(
              text,
              style: GoogleFonts.roboto(
                color: Color(0xFF0E435C),
                fontSize: 17,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
