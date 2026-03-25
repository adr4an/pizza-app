import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/core/resources/data_state.dart';
import 'package:pizza_app/features/home/data/repositories/hive_db_impl.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';

part 'get_pizza_event.dart';
part 'get_pizza_state.dart';

class GetPizzaBloc extends Bloc<GetPizzaEvent, GetPizzaState> {
  final HiveDbImpl _localProvider;
  StreamSubscription? _pizzaSubscription;
  bool _isSubscribed = false;

  GetPizzaBloc(this._localProvider) 
    : super(const GetPizzaState(status: GetPizzaStatus.initial)) {

    on<GetPizzaEvent>((event, emit) async {
      final DataState<List<PizzaEntity>> cached = 
        await _localProvider.getPizzas();

      // emit cached data immediately if available
      if (cached is DataSuccess && cached.data!.isNotEmpty) {
        logger.i("Pizzas from cache: ${cached.data?.length}");
        emit(state.copyWith(
          status: GetPizzaStatus.getPizzaSuccess,
          pizzas: cached.data,
        ));
      } else {
        emit(state.copyWith(status: GetPizzaStatus.loading));
      }

      // subscribe ONCE — prevent re-subscribing when hot reloads or multiple events 
      if (_isSubscribed) return;
      _isSubscribed = true;

      _pizzaSubscription = _localProvider.watchFirestore().listen(
        (pizzas) {
          logger.i("Firestore update: ${pizzas.length}");
          add(PizzaUpdated(pizzas));
        },
        onError: (e) => logger.e("Stream error: $e"),
      );
    });
  
    // handle real-time Firestore updates
    on<PizzaUpdated>((event, emit) async {
      // save fresh data to Hive
      await _localProvider.savePizzasToHive(event.pizzas);

      // emit new state with fresh data
      emit(state.copyWith(
        status: GetPizzaStatus.getPizzaSuccess,
        pizzas: List.from(event.pizzas), // new list reference forces UI rebuild
      ));

      logger.i("UI updated with fresh Firestore data ✓");
    });
  }

  @override
  Future<void> close() {
    _pizzaSubscription?.cancel();
    return super.close();
  }
}
