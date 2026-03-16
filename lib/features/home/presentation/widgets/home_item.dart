import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/core/utils/custom_loading_widget.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/pages/pizza_details_page.dart';
import 'package:pizza_app/features/home/presentation/themes/home_text_styles.dart';
import 'package:pizza_app/features/home/presentation/widgets/badge_helper.dart';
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
              child: CachedNetworkImage(
                imageUrl: product.imgUrl,
                height: 130,
                width: double.infinity,
                fit: BoxFit.contain,
                placeholder: (context, url) => Container(
                  height: 130,
                  color: Colors.grey[200],
                  child: Center(child: CustomLoading.showWithStyle(context)),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 130,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported, color: Colors.grey),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

            // Veg + Discount badges
            Row(
              children: [
                BadgeHelper(
                  label: product.isVeg ? 'VEG' : 'NON-VEG',
                  color: product.isVeg ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 6),
                if (product.discount > 0)
                  BadgeHelper(
                    label: '${product.discount}% OFF',
                    color: Colors.blue,
                  ),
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

            RatingStars(rating: product.rating, size: 15,),
          ],
              ),
            ),

          ],
        ),
      ),
    );
  }

}