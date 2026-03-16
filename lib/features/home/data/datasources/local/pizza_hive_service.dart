import 'dart:async';
import 'package:hive/hive.dart';
import 'package:pizza_app/core/constants/hive_key.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/hive_helper/entities/pizza_entity_hive.dart';
import 'package:pizza_app/hive_helper/hive_types.dart';

class PizzaHiveService {
  static const String _boxKey = DbKeys.dbProducts;

   // Store list of List<PizzaEntityHive>
  late final Box <PizzaEntityHive> _productBox;

  Future<void> registerAdapter() async {
    try {
      if (!Hive.isAdapterRegistered(HiveTypes.pizzaEntityHive)) {
        Hive.registerAdapter(PizzaEntityHiveAdapter());
      }
      if (!Hive.isAdapterRegistered(HiveTypes.macros)) {
        Hive.registerAdapter(MacrosAdapter());
      }

      if (!Hive.isBoxOpen(_boxKey)) {
        _productBox = await Hive.openBox<PizzaEntityHive>(_boxKey); // ✅ assign here
      } else {
        _productBox = Hive.box<PizzaEntityHive>(_boxKey); // ✅ assign existing box
      }

      logger.i('PizzaHiveService: box opened ✓');
    } catch (e) {
      logger.e('Error registering adapter or opening box: $e');
    }
  }

  // savePizzas — receives clean entity, converts to hive internally
  Future<void> savePizzas(List<PizzaEntity> pizza) async {
    try {
      // to avoid duplicates
      await _productBox.clear();

      final hiveList = pizza.map(
        (e) => PizzaEntityHive.fromEntity(e)
      ).toList();

      await _productBox.addAll(hiveList);
      logger.i('PizzaHiveService: saved ${pizza.length} pizzas ✓');
    } catch (e) {
      logger.e('PizzaHiveService: error saving pizzas: $e');
    }
  }

  // getCachedPizzas — reads hive, converts back to clean entity
  Future<List<PizzaEntity>> getPizzasLocal() {
    try {
        // check if the box is loaded in memory and has data
        if (_productBox.isOpen && _productBox.isNotEmpty) {
          return Future.value(
            _productBox.values.map((e) => e.toEntity()).toList()
          );
        } else {
          return Future.value([]);
        }
      }

      catch (e) {
        logger.e('Error fetching products: $e');
        return Future.value([]);
      }
  }

  // check if cache exists
  bool get isDataExist => _productBox.isNotEmpty;

  // clear cache
  Future<void> clearCache() async {
    try {
      await _productBox.clear();
      logger.i('PizzaHiveService: cache cleared ✓');
    } catch (e) {
      logger.e('PizzaHiveService: error clearing cache: $e');
    }
  }

}