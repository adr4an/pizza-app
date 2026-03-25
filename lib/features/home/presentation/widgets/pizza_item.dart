import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/core/utils/custom_loading_widget.dart';
import 'package:pizza_app/core/utils/price_calculator.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/pages/pizza_details_page.dart';
import 'package:pizza_app/features/home/presentation/themes/home_theme.dart';
import 'package:pizza_app/features/home/presentation/widgets/helper/badge_helper.dart';

class PizzaItem extends StatelessWidget {
  final PizzaEntity product;

  const PizzaItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final bool hasDiscount = PriceCalculator.hasDiscount(product.discount);
    final String discountedPrice = PriceCalculator.formattedDiscountedPrice(
      product.price,
      product.discount,
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(100),
          topRight: Radius.circular(100),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(0, 4),
            blurRadius: 16,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(100),
          topRight: Radius.circular(100),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PizzaDetails(pizza: product),
              ),
            );
          },
          
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(100),
            topRight: Radius.circular(100),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Pizza image — arch shape
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(100),
                  topRight: Radius.circular(100),
                ),
                child: CachedNetworkImage(
                  imageUrl: product.imgUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 150,
                    color: Colors.grey[100],
                    child: Center(child: CustomLoading.showWithStyle(context)),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 150,
                    color: Colors.grey[100],
                    child: const Icon(Icons.image_not_supported, color: Colors.grey),
                  ),
                ),
              ),

              // Details section
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Badges
                    Row(
                      children: [
                        BadgeHelper(
                          label: product.isVeg ? 'VEG' : 'NON-VEG',
                          color: product.isVeg ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 6),

                        if (hasDiscount)
                          BadgeHelper(
                            label: '${product.discount}% OFF',
                            color: Colors.orange,
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Name
                    Text(
                      product.name,
                      style: HomeTextStyles.pizzaName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),

                    // Description
                    Text(
                      product.description,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),

                    // Price + Add button
                    Padding(
                      padding: const EdgeInsets.only(right: 3.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            hasDiscount
                                ? discountedPrice
                                : '\$${product.price}.00',
                            style: HomeTextStyles.pizzaPrice,
                          ),
                          
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE65100),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}