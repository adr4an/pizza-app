import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/features/auth/presentation/bloc/login/login_bloc.dart';

class TopBar {

  PreferredSizeWidget show(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.surface,
      
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.local_pizza,
            color: Colors.amber,
            size: 30, // no SizedBox needed
          ),
          const SizedBox(width: 8),
          Text(
            'PIZZA',
            style: GoogleFonts.poppins(
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),

      // Logout Button
      actions: [
        IconButton(
          onPressed:() {
            di<LoginBloc>().add(LogOutRequested());
          }, 
          icon: const Icon(
            Icons.logout,
          ),
    
        )
      ],

      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1.0),
        child: Divider(
          height: .5,
          thickness: .5,
          color: Colors.grey,
        ),
      ),
    );
  }
}