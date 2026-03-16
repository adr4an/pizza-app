import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/themes/detail_theme.dart';
import 'package:pizza_app/features/home/presentation/widgets/macro.dart';
import 'package:pizza_app/features/home/presentation/widgets/rating_star.dart';

class PizzaDetails extends StatelessWidget {
  final PizzaEntity pizza;

  const PizzaDetails({
    super.key, 
    required this.pizza,
  });


  @override
  Widget build(BuildContext context) {

    // calculate original price before discount
    final originalPrice = pizza.discount > 0
        ? (pizza.price / (1 - pizza.discount / 100)).toStringAsFixed(2)
        : null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          pizza.name,
          style: DetailTextStyles.appTitle,
        ),

        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 18,
            ),
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              // Image
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width * 0.71,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(1, 2),
                      blurRadius: 5
                    )
                  ],
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(pizza.imgUrl), 
                    fit: BoxFit.contain,
                  ),
                ),
              ),    const SizedBox(height: 30,),

              // Name + Price * Discounted Price + Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pizza.name,
                        style: DetailTextStyles.pizzaName,
                      ),

                      RatingStars(
                        rating: pizza.rating,
                        size: 17,
                      ),
                    ],
                  ),
                  
                  Column(
                    children: [
                      Text(
                        '\$${pizza.price.toStringAsFixed(2)}',
                        style: DetailTextStyles.pizzaPrice,
                      ),

                                // original price (strikethrough) — only if discount > 0
                      if (originalPrice != null)
                        Text(
                          "\$$originalPrice",
                          style: DetailTextStyles.discountedPrice,
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30,),

              // Description
              Text(
                pizza.description,
                style: DetailTextStyles.description,
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 30,),

              // Macros
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  MyMacroWidget(
                    config: MacroConfig.calories(pizza.macro.calories)
                  ),
                  const SizedBox(width: 8),
                  
                  MyMacroWidget(
                    config: MacroConfig.protein(pizza.macro.protein)
                  ),
                  const SizedBox(width: 8),

                  MyMacroWidget(
                    config: MacroConfig.fat(pizza.macro.fat)
                  ),
                  const SizedBox(width: 8),

                  MyMacroWidget(
                    config: MacroConfig.carbs(pizza.macro.carbs)
                  ),
                ],
              )
            ],
          )
        ),
      ),
    
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: DetailColors.buttonBackground,
            minimumSize: const Size(double.infinity, 55), // full width
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(
            'Buy Now',
            style: DetailTextStyles.buyNowButton,
          ),
        ),
      ),
    );
  }
}