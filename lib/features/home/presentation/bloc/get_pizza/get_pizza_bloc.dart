import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/core/resources/data_state.dart';
import 'package:pizza_app/features/home/data/repositories/hive_db_impl.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';

part 'get_pizza_event.dart';
part 'get_pizza_state.dart';

class GetPizzaBloc extends Bloc<GetPizzaEvent, GetPizzaState> {
  final HomeDbImpl _localProvider;

  GetPizzaBloc(this._localProvider) 
    : super(const GetPizzaState(status: GetPizzaStatus.initial)) {

    on<GetPizzaEvent>((event, emit) async {
      emit(state.copyWith(status: GetPizzaStatus.loading));

      // Get data success or failure
      final DataState<List<PizzaEntity>> dataState = 
        await _localProvider.getPizzas();

      if (dataState is DataSuccess<List<PizzaEntity>>) {
        logger.i("Pizzas Successfully emitted: ${dataState.data?.length}");
        emit(state.copyWith(
          status: GetPizzaStatus.getPizzaSuccess,
          pizzas: dataState.data
        ));
      }

      // Failed State
      else {
        // determine if error or no data message
        final String message = (dataState is DataError)
            ? dataState.error ?? 'Unknown error'
            : 'No product available';

        emit(state.copyWith(
          status: GetPizzaStatus.getPizzaFailed,
          errorMessage: message
        ));
      }

    });
  }

}
