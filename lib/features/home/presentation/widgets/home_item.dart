import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/pages/pizza_details.dart';
import 'package:pizza_app/features/home/presentation/themes/home_text_styles.dart';
import 'package:pizza_app/features/home/presentation/widgets/rating_star.dart';

class HomeItem extends StatelessWidget {
  final PizzaEntity product;

  const HomeItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // calculate original price before discount
    final originalPrice = product.discount > 0
        ? (product.price / (1 - product.discount / 100)).toStringAsFixed(2)
        : null;

    return Material(
      color: Colors.grey[200],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context, MaterialPageRoute(
              builder: (context) => PizzaDetails(pizza: product,)
            )
          );
        },
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(
                product.imgUrl,
                height: 130,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 130,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported, 
                  color: Colors.grey),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Veg + Spicy badges
                  Row(
                    children: [
                      _badge(
                        product.isVeg ? 'VEG' : 'NON-VEG',
                        product.isVeg ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 6),
                      product.spicy == 1 ? _badge('NORMAL', Colors.orange) : 
                        product.spicy == 2 ? _badge('SPICY', Colors.red) : 
                          product.spicy == 3 ? _badge('VERY SPICY', Colors.red) : Container(),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Name
                  Text(
                    product.name,
                    style: HomeTextStyles.pizzaName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  
                  // Price + Add button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // current price
                          Text(
                            "\$${product.price}.00",
                            style: HomeTextStyles.pizzaPrice,
                          ),

                          // original price (strikethrough) — only if discount > 0
                          if (originalPrice != null)
                            Text(
                              "\$$originalPrice",
                              style: HomeTextStyles.discountedPrice,
                            ),
                        ],
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(CupertinoIcons.add_circled_solid),
                      ),
                    ],
                  ),

                  RatingStars(rating: product.rating!, size: 14,),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  // badge helper
  Widget _badge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: color.withValues(alpha: 0.20),
        border: Border.all(color: color, width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

}