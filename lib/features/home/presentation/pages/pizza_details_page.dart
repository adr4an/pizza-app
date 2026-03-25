import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/themes/detail_theme.dart';
import 'package:pizza_app/features/home/presentation/widgets/helper/detail_bottom.dart';
import 'package:pizza_app/features/home/presentation/widgets/helper/macro_helper.dart';
import 'package:pizza_app/features/home/presentation/widgets/helper/rating_star_helper.dart';
import 'package:flutter/material.dart';

class PizzaDetails extends StatefulWidget {
  final PizzaEntity pizza;

  const PizzaDetails({
    super.key, 
    required this.pizza,
  });

  @override
  State<PizzaDetails> createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20, right: 20, top: MediaQuery.of(context).size.height * 0.05
            ),
            child: Column(
              children: [

                // Image
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.height * 0.40,
                  child: CachedNetworkImage(
                    imageUrl: widget.pizza.imgUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[200],
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 30,),

                Text(
                  widget.pizza.name,
                  style: DetailTextStyles.pizzaName,
                ),
                const SizedBox(height: 8,),

                 // Price with discount
        
                // Name + Price * Discounted Price + Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
        
                        RatingStars(
                          rating: widget.pizza.rating,
                          size: 16,
                          showFull: false,
                        ),
                        const SizedBox(width: 12),

                        Icon(
                            Icons.access_time_rounded,
                            size: 15, color: Colors.grey[600],
                            fontWeight: FontWeight.w700,
                        ),
                        const SizedBox(width: 4),

                        Text(
                          '30min',
                          style: GoogleFonts.poppins(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
                const SizedBox(height: 35,),
                
                // Description
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Description',
                      style: DetailTextStyles.description.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87
                      ),
                    ),
                    const SizedBox(height: 5,),
                            
                    // Description
                    Text(
                      widget.pizza.description,
                      style: DetailTextStyles.description,
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
                const SizedBox(height: 35,),

                // Macros
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    MyMacroWidget(
                      config: MacroConfig.calories(widget.pizza.macro.calories)
                    ),
                    const SizedBox(width: 8),
                    
                    MyMacroWidget(
                      config: MacroConfig.protein(widget.pizza.macro.protein)
                    ),
                    const SizedBox(width: 8),
        
                    MyMacroWidget(
                      config: MacroConfig.fat(widget.pizza.macro.fat)
                    ),
                    const SizedBox(width: 8),
        
                    MyMacroWidget(
                      config: MacroConfig.carbs(widget.pizza.macro.carbs)
                    ),
                  ],
                )
              ],
            )
          ),
        ),
      ),
      
      bottomNavigationBar: CustomNavButtom(pizza: widget.pizza),
    );
  }
}