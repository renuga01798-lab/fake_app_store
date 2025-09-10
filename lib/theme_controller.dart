import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeController {
  static const Color primaryColor = Color.fromARGB(255, 255, 119, 0);
  static const Color containerPrimaryColor = Color.fromARGB(255, 245, 242, 242);
  static const Color blackColor = Colors.black;
  static Color whiteColor = Colors.white;
  static TextStyle textTheme({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w500,
    Color color = Colors.black,
    double height = 0.9,
    double letterSpacing = 0.5,
  }) {
    return GoogleFonts.urbanist(
      decoration: TextDecoration.none,
      decorationThickness: 0,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
