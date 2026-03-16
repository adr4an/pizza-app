import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailTextStyles {
  DetailTextStyles._();

  // Appbar title
  static final appTitle = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: const Color(0xFF1A1A2E),
  );

  // Pizza name
  static final pizzaName = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: const Color(0xFF1A1A2E),
  );

  // Current price
  static final pizzaPrice = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.lightBlue,
  );

  // Pizza size
  static final pizzaBadge = GoogleFonts.poppins(
    color: Colors.white,
    fontSize: 9,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.5,
  );

  // Discounted/original price
  static final discountedPrice = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: Colors.grey,
    decoration: TextDecoration.lineThrough,
  );

  // Description
  static final description = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: Colors.grey[600],
  );

  // Macro value (847, 58g, etc)
  static final macroValue = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: const Color(0xFF1A1A2E),
  );

  // Macro label (Calories, Protein, etc)
  static final macroLabel = GoogleFonts.poppins(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: Colors.grey,
  );

  // Buy Now button
  static final buyNowButton = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Rating
  static final rating = GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: Colors.grey[600],
  );
}

class DetailColors {
  DetailColors._();

  static const background = Color(0xFFFFFBF5);     // warm cream
  static const cardBackground = Colors.white;       // macro cards
  static const buttonBackground = Color(0xFF2D6A4F); // buy now button
  static const priceColor = Color(0xFF2D6A4F);      // dark green
  static const imageBackground = Color(0xFFF0EDE8); // image card bg
}