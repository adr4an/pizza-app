import 'package:hive/hive.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/hive_helper/fields/macros_fields.dart';
import 'package:pizza_app/hive_helper/hive_types.dart';
import 'package:pizza_app/hive_helper/hive_adapters.dart';
import 'package:pizza_app/hive_helper/fields/pizza_entity_hive_fields.dart';

part 'pizza_entity_hive.g.dart';

@HiveType(typeId: HiveTypes.pizzaEntityHive, adapterName: HiveAdapters.pizzaEntityHive)
class PizzaEntityHive extends HiveObject{
	@HiveField(PizzaEntityHiveFields.pizzaId)
  final String pizzaId;
	@HiveField(PizzaEntityHiveFields.name)
  final String name;
	@HiveField(PizzaEntityHiveFields.description)
  final String description;
	@HiveField(PizzaEntityHiveFields.imgUrl)
  final String imgUrl;
	@HiveField(PizzaEntityHiveFields.price)
  final int price;
	@HiveField(PizzaEntityHiveFields.discount)
  final int discount;
	@HiveField(PizzaEntityHiveFields.spicy)
  final int spicy;
	@HiveField(PizzaEntityHiveFields.isVeg)
  final bool isVeg;
	@HiveField(PizzaEntityHiveFields.macro)
  final MacrosHive macro;
	@HiveField(PizzaEntityHiveFields.rating)
  final double rating;

  PizzaEntityHive({
    required this.pizzaId,
    required this.name,
    required this.description,
    required this.imgUrl,
    required this.price,
    required this.spicy,
    required this.discount,
    required this.isVeg,
    required this.macro,
    required this.rating,
  });

    // entity → hive
    factory PizzaEntityHive.fromEntity(PizzaEntity entity) {
      return PizzaEntityHive(
        pizzaId: entity.pizzaId,
        name: entity.name,
        description: entity.description,
        imgUrl: entity.imgUrl,
        price: entity.price,
        discount: entity.discount,
        spicy: entity.spicy,
        isVeg: entity.isVeg,
        rating: entity.rating,
        macro: MacrosHive(
          calories: entity.macro.calories,
          carbs: entity.macro.carbs,
          protein: entity.macro.protein,
          fat: entity.macro.fat,
        ),
      );
    }
    
    // hive → entity
    PizzaEntity toEntity() {
      return PizzaEntity(
        pizzaId: pizzaId,
        name: name,
        description: description,
        imgUrl: imgUrl,
        price: price,
        discount: discount,
        spicy: spicy,
        isVeg: isVeg,
        rating: rating,
        macro: Macro(
          calories: macro.calories,
          carbs: macro.carbs,
          protein: macro.protein,
          fat: macro.fat,
        ),
      );
    }
}


@HiveType(typeId: HiveTypes.macros, adapterName: HiveAdapters.macros)
class MacrosHive extends HiveObject{
	@HiveField(MacrosFields.carbs)
  final int carbs;
	@HiveField(MacrosFields.calories)
  final int calories;
	@HiveField(MacrosFields.protein)
  final int protein;
	@HiveField(MacrosFields.fat)
  final int fat;

  MacrosHive({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
  });

  factory MacrosHive.fromJson(Map<String, dynamic> json) {
    return MacrosHive(
      calories: json['calories'],
      carbs: json['carbs'],
      protein: json['protein'],
      fat: json['fat'],
    );
  }
}