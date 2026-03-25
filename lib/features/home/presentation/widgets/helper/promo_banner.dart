// features/home/presentation/widgets/promo_banner.dart
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
  options: CarouselOptions(
    height: 160,
    autoPlay: true,
    autoPlayInterval: const Duration(seconds: 3),
    autoPlayAnimationDuration: const Duration(milliseconds: 800),
    autoPlayCurve: Curves.fastOutSlowIn,
    enlargeCenterPage: true,
    viewportFraction: 1.0,
  ),
  items: [
    'assets/images/pizza_banner3.webp',
    'assets/images/pizza_banner4.webp',
    'assets/images/banner.jpg',
  ].map((imgPath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        imgPath,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }).toList(),
);
  }
}