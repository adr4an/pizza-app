import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/home/data/models/product_model.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/domain/repositories/firebase_repo.dart';

/* snapshots() = creates the stream and produces data
listen()    = subscribes to the stream and receives updates */
class FirebaseRepoImpl implements FbPizzaRepo<PizzaEntity> {
  final pizzaCollection = FirebaseFirestore.instance.collection('pizzas');

  @override
  Stream<List<PizzaEntity>> getPizzas() {

    try {
      return pizzaCollection
        .snapshots()
        .map(
          (val) => val.docs // get the documents from the snapshot
            .map((val) => PizzaModel.fromJson(val.data()))  
            .toList()
        );
    } 
    
    catch (e) {
      logger.e("Error fetching pizzas: $e");
      rethrow;
    }

  }
  
} 