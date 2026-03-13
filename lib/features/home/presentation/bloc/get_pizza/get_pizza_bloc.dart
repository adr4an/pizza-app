import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/home/data/repositories/firebase_repo_impl.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';

part 'get_pizza_event.dart';
part 'get_pizza_state.dart';

class GetPizzaBloc extends Bloc<GetPizzaEvent, GetPizzaState> {
  final FirebaseRepoImpl _getPizzaRepository;

  GetPizzaBloc(this._getPizzaRepository) 
    : super(const GetPizzaState(status: GetPizzaStatus.initial)) {

    on<GetPizzaEvent>((event, emit) async {
      emit(state.copyWith(status: GetPizzaStatus.loading));
          await emit.forEach(
            // Listen to the stream of pizzas from the repository
            _getPizzaRepository.getPizzas(),
            
          onData: (pizzas) {
            logger.i("Fetched ${pizzas.length} pizzas ✓");
            return state.copyWith(
              status: GetPizzaStatus.getPizzaSuccess,
              pizzas: pizzas,
            );
          },

          onError: (error, _) {
            logger.e("Failed to fetch pizzas: $error");
            return state.copyWith(
              status: GetPizzaStatus.getPizzaFailed,
              errorMessage: error.toString(),
            );
          },
          );
    });
  }

}
