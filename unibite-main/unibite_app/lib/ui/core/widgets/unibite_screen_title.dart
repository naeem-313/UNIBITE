import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteScreenTitle extends StatelessWidget {
  const UnibiteScreenTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.archivoBlack(
        fontSize: scale(38),
        letterSpacing: -1.0,
        color: Colors.black,
      ),
    );
  }
}
