import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/themes/detail_theme.dart';
import 'package:pizza_app/features/home/presentation/widgets/add_to_cart.dart';

class CustomNavButtom extends StatelessWidget {
  final PizzaEntity pizza;

  const CustomNavButtom({
    super.key,
    required this.pizza,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddToCartSheet(pizza: pizza),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: DetailColors.buttonBackground,
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          'Order Now',
          style: DetailTextStyles.buyNowButton
        ),
      ),
    );
  }
}