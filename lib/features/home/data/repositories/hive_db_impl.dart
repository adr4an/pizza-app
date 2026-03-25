import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/core/helper/connection_helper.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/core/resources/data_state.dart';
import 'package:pizza_app/features/home/data/datasources/local/pizza_hive_service.dart';
import 'package:pizza_app/features/home/data/repositories/firebase_repo_impl.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';

class HiveDbImpl {
  // Local provider
  final PizzaHiveService _localProvider;

  // Remote provider
  final FirebaseRepoImpl _firebaseRepo;

  HiveDbImpl({
    required PizzaHiveService localProvider,
    required FirebaseRepoImpl firebaseRepo,
  })  : _localProvider = localProvider,
        _firebaseRepo = firebaseRepo;

  Future<DataState<List<PizzaEntity>>> getPizzas() async {
    // Check the connection status
    final bool isConnected = 
      await di<InternetConnectionHelper>().checkInternetConnection();

    // Check if local data is available
    final bool isDbAvailable = _localProvider.isDataExist;
    
    if (isConnected) {
      try {
        // Return local data immediately if cache exists
        if (isDbAvailable) {
          final pizzas = await _localProvider.getPizzasLocal();
          
          return DataSuccess(pizzas);
        }

        // no cache — fetch from Firestore
        final pizzas = await _firebaseRepo.getPizzas().first;

        // Save to Hive for next time
        await _localProvider.savePizzas(pizzas);
        return DataSuccess(pizzas);
      } 
      
      catch (e) {
        return DataError(e.toString());
      }
    }

    // No connection - use data from hive when offline
    else {
      if (isDbAvailable){
        logger.i('No connection, fetching data from Hive...');
        final List<PizzaEntity> localSource = 
          await _localProvider.getPizzasLocal();

        return DataSuccess(localSource);
      }
    }

    return const DataError('No data available');
  }


  Stream<List<PizzaEntity>> watchFirestore() {
    return _firebaseRepo.getPizzas();
  }

  Future<void> savePizzasToHive(List<PizzaEntity> pizzas) async {
    await _localProvider.savePizzas(pizzas);
  }

}