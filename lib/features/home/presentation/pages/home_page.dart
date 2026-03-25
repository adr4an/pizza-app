import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/core/helper/connection_helper.dart';
import 'package:pizza_app/core/utils/custom_alert.dart';
import 'package:pizza_app/core/utils/custom_loading_widget.dart';
import 'package:pizza_app/core/widgets/error_page.dart';
import 'package:pizza_app/features/home/domain/entities/pizza_entity.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';
import 'package:pizza_app/features/home/presentation/widgets/category.dart';
import 'package:pizza_app/features/home/presentation/widgets/helper/promo_banner.dart';
import 'package:pizza_app/features/home/presentation/widgets/pizza_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedCategory = 'All';

  List<PizzaEntity> _filteredPizzas(List<PizzaEntity> pizzas) {
    if (_selectedCategory == 'All') return pizzas;
    if (_selectedCategory == 'Veg') return pizzas.where((p) => p.isVeg).toList();
    if (_selectedCategory == 'Non-Veg') return pizzas.where((p) => !p.isVeg).toList();
    return pizzas;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
        padding: EdgeInsets.zero,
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
      
                child: CustomScrollView (
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    const SliverToBoxAdapter(child: SizedBox(height: 5)),

                    // Promo Banner — with padding
                    const SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverToBoxAdapter(child: PromoBanner()),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 16)),

                    // Category Filter — with padding
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverToBoxAdapter(
                        child: CategoryFilter(
                          selected: _selectedCategory,
                          onSelected: (category) {
                            setState(() => _selectedCategory = category);
                          },
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 16)),

                    // Pizza Grid — with padding so shadows show
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          childCount: _filteredPizzas(state.pizzas).length,
                          (context, index) => PizzaItem(
                            product: _filteredPizzas(state.pizzas)[index],
                          ),
                        ),

                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          mainAxisExtent: 300,
                        ),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ],
                ),
              );
      
            }
      
          }, 
        )
    );
    
  }
}
