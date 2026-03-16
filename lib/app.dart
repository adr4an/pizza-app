import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/app_view.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/features/auth/presentation/bloc/auth_provider/auth_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/register/register_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider (
      providers: [
        BlocProvider(
          create: (context) => di<AuthBloc>()
        ),

        BlocProvider(
          create: (context) => di<LoginBloc>()
        ),
        
        BlocProvider(
          create: (context) => di<RegisterBloc>()
        ),

      ], 
      
      child: const MyAppView(),
    
    );
  }
}