import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/config/theme/app_theme.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/core/utils/custom_loading_widget.dart';
import 'package:pizza_app/core/widgets/main_page.dart';
import 'package:pizza_app/features/auth/presentation/bloc/auth_provider/auth_bloc.dart';
import 'package:pizza_app/features/auth/presentation/pages/welcome_screen.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';

class MyAppView extends StatelessWidget {
  const MyAppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Theme app setup
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.status == AuthStatus.unknown) {
            return Scaffold(
              body: Center(
                child: CustomLoading.showWithStyle(context)
              ),
            );
          } else if (state.status == AuthStatus.authenticated) {
            return BlocProvider(
              create: (_) => di<GetPizzaBloc>()..add(const GetPizzaEvent()), // ✓
              child: const MainPage(),
            );
          } else {
            return const WelcomeScreen();
          }
        },
      ),
    );
  }
}
