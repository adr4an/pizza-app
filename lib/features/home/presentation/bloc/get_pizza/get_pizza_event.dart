part of 'get_pizza_bloc.dart';

class GetPizzaEvent extends Equatable {
  const GetPizzaEvent();

  @override
  List<Object> get props => [];
}

// Triggered to fetch pizzas and listen for real-time updates
class PizzaUpdated extends GetPizzaEvent {
  final List<PizzaEntity> pizzas;

  const PizzaUpdated(this.pizzas);
}