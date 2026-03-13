import 'package:hive/hive.dart';
import 'package:pizza_app/hive_helper/fields/macro_fields.dart';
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
  final Macro macro;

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
  });
  
}


@HiveType(typeId: HiveTypes.macro, adapterName: HiveAdapters.macro)
class Macro extends HiveObject{
	@HiveField(MacroFields.carbs)
  final int carbs;
	@HiveField(MacroFields.protein)
  final int protein;
	@HiveField(MacroFields.fat)
  final int fat;

  Macro({
    required this.carbs,
    required this.protein,
    required this.fat,
  });
}