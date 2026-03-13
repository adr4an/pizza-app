import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';

class PizzaModel extends PizzaEntity {

  PizzaModel({
    required super.pizzaId,
    required super.description,
    required super.name,
    required super.imgUrl, 
    required super.price,
    required super.spicy, 
    required super.rating,
    required super.discount, 
    required super.isVeg,
    required super.macro,
  });

  // Create PizzaModel from JSON retrieved from database
  factory PizzaModel.fromJson(Map<String, dynamic> map) {
    return PizzaModel(
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      pizzaId: map['pizzaId'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      imgUrl: map['imgUrl'] as String,
      price: map['price'] as int,
      spicy: map['spicy'] as int,
      discount: map['discount'] as int,
      isVeg: map['isVeg'] as bool,
      macro: Macro(
        calories: map['macro']['calories'] as int,
        carbs: map['macro']['carbs'] as int,
        protein: map['macro']['protein'] as int,
        fat: map['macro']['fat'] as int,
      ),
    );
  }

}
