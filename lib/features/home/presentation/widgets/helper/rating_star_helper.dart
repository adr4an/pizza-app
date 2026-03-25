import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final bool showFull; // true = 5 stars, false = 1 star

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 14,
    this.showFull = false, // default = 1 star
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showFull)
          // 5 stars mode
          Row(
            children: List.generate(5, (index) {
              if (index < rating.floor()) {
                return Icon(Icons.star_rounded, color: Colors.orange, size: size);
              } else if (index < rating) {
                return Icon(Icons.star_half_rounded, color: Colors.orange, size: size);
              } else {
                return Icon(Icons.star_border_rounded, color: Colors.orange, size: size);
              }
            }),
          )
        else
          // 1 star mode
          Icon(Icons.star_border, color: Colors.orange, size: size),

        const SizedBox(width: 4),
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