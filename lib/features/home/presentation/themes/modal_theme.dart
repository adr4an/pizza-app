import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ModalTextStyles {
  ModalTextStyles._();

  // Pizza name in modal
  static final pizzaName = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: const Color(0xFF1A1A2E),
  );

  // Price in modal
  static final pizzaPrice = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.lightBlue,
  );

  // Spicy level title
  static final sectionTitle = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: const Color(0xFF1A1A2E),
  );

  // Spicy option label
  static final spicyLabel = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  // Add to Cart button
  static final buttonLabel = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}

class ModalColors {
  ModalColors._();

  static const darkSelected = Color(0xFF1A1A2E);
  static const unselectedBg = Color(0xFFF5F5F5);
  static const unselectedBorder = Color(0xFFE0E0E0);
  static const buttonBackground = Color(0xFF2D6A4F);
}