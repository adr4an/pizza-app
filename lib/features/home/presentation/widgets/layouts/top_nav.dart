import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopBar {
  PreferredSizeWidget show(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFFAF6F0),
      elevation: 0,
      titleSpacing: 16,

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pizza icon + PIZZA title
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.local_pizza,
                color: Colors.orange,
                size: 28,
              ),
              const SizedBox(width: 8),
              Text(
                'PIZZA',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),

          // Subtitle
          Text(
            'Upgrade my plan',
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.lightBlue,
            ),
          ),
        ],
      ),

      // Hamburger menu
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () {
              // TODO: open drawer or menu
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 22,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  width: 16,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  width: 22,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],

      // set toolbar height to fit 2 lines
      toolbarHeight: 65,
    );
  }
}