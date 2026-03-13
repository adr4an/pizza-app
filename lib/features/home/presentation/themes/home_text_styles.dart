import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// features/home/theme/home_text_styles.dart
class HomeTextStyles {
  HomeTextStyles._();

  static final pizzaName = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.bold,
  );

  static final pizzaDescription = GoogleFonts.poppins(
    fontSize: 12,
    color: Colors.grey,
  );

  static final pizzaPrice = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: Colors.blueAccent
  );

  static final discountedPrice = GoogleFonts.poppins(
    fontSize: 11,
    color: Colors.grey,
    fontWeight: FontWeight.w800,
    decoration: TextDecoration.lineThrough
  );

}