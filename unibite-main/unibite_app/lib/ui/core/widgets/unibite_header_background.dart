import 'package:flutter/material.dart';

import '../layout/unibite_layout.dart';

class UnibiteHeaderBackground extends StatelessWidget {
  const UnibiteHeaderBackground({super.key, this.height = 260});

  final double height;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final endColor = isDark ? unibiteDarkBg : unibiteBg;

    return Positioned(
      left: scale(-88),
      top: scale(-100),
      child: Container(
        width: scale(618),
        height: scale(height),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.elliptical(scale(309), scale(height / 2)),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [unibiteOrange, endColor],
            stops: const [0.35, 1.0],
          ),
        ),
      ),
    );
  }
}
