part of 'get_pizza_bloc.dart';

enum GetPizzaStatus { initial, loading, getPizzaSuccess, getPizzaFailed}

class GetPizzaState extends Equatable {
  final GetPizzaStatus status;
  final String? errorMessage;
  final List<PizzaEntity> pizzas;

  const GetPizzaState({
    required this.status,
    this.pizzas = const [],
    this.errorMessage,
  });

  GetPizzaState copyWith({
    GetPizzaStatus? status,
    String? errorMessage,
    List<PizzaEntity>? pizzas,
  }) {
    return GetPizzaState(
      pizzas: pizzas ?? this.pizzas,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
    
  @override
  List<Object> get props => [status, errorMessage ?? '', pizzas];

}