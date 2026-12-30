import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteScreenTitle extends StatelessWidget {
  const UnibiteScreenTitle(this.text, {super.key, this.showUnderline = false});

  final String text;
  final bool showUnderline;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
            fontSize: scale(34),
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
            height: 1.1,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        if (showUnderline) ...[
          SizedBox(height: scale(4)),
          Container(
            width: scale(140),
            height: scale(5),
            decoration: BoxDecoration(
              color: unibiteOrange,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ],
    );
  }
}
