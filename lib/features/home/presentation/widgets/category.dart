import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryFilter extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const CategoryFilter({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    final categories = [
      {'label': 'All', 'value': 'All'},
      {'label': '🥦 Veg', 'value': 'Veg'},
      {'label': '🍗 Non-Veg', 'value': 'Non-Veg'},
    ];

    // then in the map
    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: Text(
            "Categories",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // title row stays the same...
        Row(
          children: categories.map((category) {
            final bool isSelected = selected == category['value'];
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => onSelected(category['value']!),
                
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: isSelected
                        ? Colors.red[500]
                        : Colors.white,
                    boxShadow: isSelected
                        ? []
                        : [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.30),
                              blurRadius: 8,
                              offset: const Offset(1, 2),
                              spreadRadius: 1,
                            ),
                          ],
                  ),
                  child: Text(
                    category['label']!,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}