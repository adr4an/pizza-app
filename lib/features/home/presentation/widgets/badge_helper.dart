import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/presentation/themes/detail_theme.dart';

class BadgeHelper extends StatelessWidget {
  final String label;
  final Color color;

  const BadgeHelper({
    super.key,
    required this.label,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: color, // solid fill ✅
      ),
      child: Text(
        label,
        style: DetailTextStyles.pizzaBadge,
      ),
    );
  }
}