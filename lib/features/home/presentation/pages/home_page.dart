import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/login/login_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold (

      appBar: AppBar(
        // logut button
   
        actions: [
          IconButton(
            onPressed: () {
              context.read<LoginBloc>()
                .add(LogOutRequested());
            }, 
            icon: const Icon(Icons.logout),
          ),
        ],
        
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: Divider(
            height: 1.0,
            thickness: 1.0,
            color: Colors.grey,
          ),
        ),
      ),
      
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: const Text(
            'Home Page!',
            style: TextStyle(
              fontSize: 24, 
              fontWeight: FontWeight.bold
            ),
          ),
        ),
      )
    );
  }
}