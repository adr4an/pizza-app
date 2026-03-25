// lib/core/pages/main_page.dart
import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/presentation/pages/home_page.dart';
import 'package:pizza_app/features/home/presentation/widgets/layouts/top_nav.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const Center(child: Text('Cart')),    // placeholder
    const Center(child: Text('Profile')), // placeholder
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        backgroundColor: const Color(0xFFFAF6F0),
        appBar: TopBar().show(context),

        body: _pages[_currentIndex],

    );
  }
}