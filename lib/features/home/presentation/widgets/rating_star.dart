import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 14,
  });

  @override

  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // stars
        Row(
          // Iterate 5 times and return the stars
          children: List.generate(5, (index) {
            if (index < rating.floor()) {
              // full star
              return Icon(Icons.star, color: Colors.orange, size: size);
            } else if (index < rating) {
              // half star
              return Icon(Icons.star_half, color: Colors.orange, size: size);
            } else {
              // empty star
              return Icon(Icons.star_border, color: Colors.orange, size: size);
            }
          }),
        ),
        const SizedBox(width: 4),

        // rating number
        Text(
          rating.toStringAsFixed(1),
          style: GoogleFonts.poppins(
            fontSize: size - 2, 
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}