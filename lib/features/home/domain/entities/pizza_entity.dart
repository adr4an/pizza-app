
class PizzaEntity {
  final String pizzaId;
  final String name;
  final String description;
  final String imgUrl;
  final int price;
  final int discount;
  final int spicy;
  final bool isVeg;
  final Macro macro;
  final double? rating;

  PizzaEntity({
    required this.pizzaId,
    required this.name,
    required this.description,
    required this.imgUrl,
    required this.price,
    required this.spicy,
    required this.discount, 
    required this.isVeg,
    required this.macro,
    this.rating = 0.0,
  });

  
}

class Macro {
  final int carbs;
  final int calories;
  final int protein;
  final int fat;

  Macro({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
  });
}