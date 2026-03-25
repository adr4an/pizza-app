import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pizza_app/features/home/presentation/themes/detail_theme.dart';

// predefined macros details
class MacroConfig {
  final String title;
  final int value;
  final IconData icon;
  final Color iconColor;

  const MacroConfig({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  // predefined macros
  static MacroConfig calories(int value) => MacroConfig(
    title: 'Calories',
    value: value,
    icon: FontAwesomeIcons.fire,
    iconColor: Colors.redAccent,
  );

  static MacroConfig protein(int value) => MacroConfig(
    title: 'Protein',
    value: value,
    icon: FontAwesomeIcons.dumbbell,
    iconColor: Colors.blueAccent,
  );

  static MacroConfig fat(int value) => MacroConfig(
    title: 'Fat',
    value: value,
    icon: FontAwesomeIcons.droplet,
    iconColor: Colors.orangeAccent,
  );

  static MacroConfig carbs(int value) => MacroConfig(
    title: 'Carbs',
    value: value,
    icon: FontAwesomeIcons.wheatAwn,
    iconColor: Colors.green,
  );
}

// macro widget
class MyMacroWidget extends StatelessWidget {
  final MacroConfig config;

  const MyMacroWidget({
    required this.config,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              offset: const Offset(2, 2),
              blurRadius: 5,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                config.icon, color: config.iconColor
              ),
              const SizedBox(height: 4),

              // value
              Text(
                config.title == 'Calories'
                    ? '${config.value}'
                    : '${config.value}g',
                style: DetailTextStyles.macroValue,
              ),

              // label
              Text(
                config.title,
                style: DetailTextStyles.macroLabel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}