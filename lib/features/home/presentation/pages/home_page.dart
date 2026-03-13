import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';
import 'package:pizza_app/features/home/presentation/widgets/app_bar.dart';
import 'package:pizza_app/features/home/presentation/widgets/home_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Show the screen size
    Size size = MediaQuery.of(context).size;
    logger.i("Width: ${size.width}, Height: ${size.height}");
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: TopBar().show(context),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<GetPizzaBloc, GetPizzaState>(
          builder: (context, state) {
            return GridView.builder(
              // Size of the grid
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 270, // reduce from 340 → 260
              ),

              itemCount: state.pizzas.length,
              itemBuilder: (context, index) {
                return HomeItem(
                    product: state.pizzas[index],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
