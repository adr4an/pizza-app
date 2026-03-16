import 'package:hive/hive.dart';
import 'package:pizza_app/hive_helper/entities/pizza_entity_hive.dart';

void registerAdapters() {
	Hive.registerAdapter(PizzaEntityHiveAdapter());
	Hive.registerAdapter(MacrosAdapter());
}
