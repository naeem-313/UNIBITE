import 'package:flutter/material.dart';

/// Full-screen amber→orange gradient used behind the food category screens.
class UnibiteCategoryBackground extends StatelessWidget {
  const UnibiteCategoryBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFB000), Color(0xFFFF9100)],
          ),
        ),
      ),
    );
  }
}
