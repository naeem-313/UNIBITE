import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibitePriceRangeTitle extends StatelessWidget {
  const UnibitePriceRangeTitle({
    super.key,
    required this.minRm,
    required this.maxRm,
  });

  final int minRm;
  final int maxRm;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final style = GoogleFonts.archivoBlack(fontSize: scale(28), height: 1.1);
    return Text.rich(
      TextSpan(
        style: style.copyWith(color: Colors.black),
        children: [
          const TextSpan(text: 'RM '),
          TextSpan(
            text: '$minRm',
            style: style.copyWith(color: unibiteOrange),
          ),
          const TextSpan(text: ' - RM '),
          TextSpan(
            text: '$maxRm',
            style: style.copyWith(color: unibiteOrange),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
