import 'package:flutter/material.dart';

import '../layout/unibite_layout.dart';

class UnibiteHeaderBackground extends StatelessWidget {
  const UnibiteHeaderBackground({super.key, this.height = 280});

  final double height;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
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
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [unibiteOrange, unibiteBg],
            stops: [0.4, 1.0],
          ),
        ),
      ),
    );
  }
}
