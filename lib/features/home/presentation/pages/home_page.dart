import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/core/helper/connection_helper.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/core/utils/custom_alert.dart';
import 'package:pizza_app/core/utils/custom_loading_widget.dart';
import 'package:pizza_app/core/widgets/error_page.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';
import 'package:pizza_app/features/home/presentation/widgets/app_bar.dart';
import 'package:pizza_app/features/home/presentation/widgets/home_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final ThemeData theme = Theme.of(context);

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
        child: BlocConsumer<GetPizzaBloc, GetPizzaState>(

          listener:(context, state) async {
            if (state.status == GetPizzaStatus.getPizzaFailed) {
              CustomAlert.show(context, state.errorMessage);
            } 
            
            else if (state.status == GetPizzaStatus.getPizzaSuccess) {
              final bool isConnected = 
                await di<InternetConnectionHelper>().checkInternetConnection();

              final String message = isConnected ? 
                "Data from Firestore" : "Data from Cache";

              // ignore: use_build_context_synchronously
              CustomAlert.show(context, message);
            }
          },
          
          builder:(context, state) {
            if (state.status == GetPizzaStatus.loading) {
              return CustomLoading.showWithStyle(context);
            }

            else if (state.status == GetPizzaStatus.getPizzaFailed) {
              return CommonErrorPage(
                isForNetwork: true, 
                description: state.errorMessage, 
                onRetry:() {
                  context.read<GetPizzaBloc>().add(const GetPizzaEvent());
                },
              );
            } 

            else {

              return LiquidPullToRefresh(
                backgroundColor: theme.scaffoldBackgroundColor,
                color: theme.colorScheme.primary,
                height: 100,
                animSpeedFactor: 2.0,
                borderWidth: 2.5,
                showChildOpacityTransition: false, // keeps grid visible while refreshing

                onRefresh: () async {
                  context.read<GetPizzaBloc>().add(const GetPizzaEvent());
                  await Future.delayed(const Duration(milliseconds: 800));
                },

                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 270,
                  ),
                  itemCount: state.pizzas.length,
                  itemBuilder: (context, index) {
                    return HomeItem(product: state.pizzas[index]);
                  },
                ),
              );

            }

          }, 
        )
      ),
    );
  }
}
