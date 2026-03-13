// import 'package:hive/hive.dart';
// import 'package:pizza_app/core/helper/log_helper.dart';
// import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
// import 'package:pizza_app/features/home/domain/repositories/hive_repo.dart';

// class HomeDbService implements HomeRepository {
//   // Box key
//   static const String _boxKey = 'home_box';

//   // Procut Box (store List<Product>)
//   late final Box<List<PizzaEntity>> _productBox;

//   // register the adapter and open the box
//   Future<void> registerAdapter() async {
//     try {
//       Hive.registerAdapter(PizzaEntityAdapter());
//       Hive.registerAdapter(MacroAdapter());

//       _productBox = await Hive.openBox<List<PizzaEntity>>(_boxKey);
//     }

//     catch (e) {
//       logger.e('Error registering adapter or opening box: $e');
//     }
//   }

//   @override
//   Stream<List<String>> fetch() {
//     throw UnimplementedError();
//   }

//   @override
//   Future<void> insert() {
//     throw UnimplementedError();
//   }

//   @override
//   Future<bool> isExist() {
//     throw UnimplementedError();
//   }

// }