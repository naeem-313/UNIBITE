import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteBrandFooter extends StatelessWidget {
  const UnibiteBrandFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/logo/unibite_logo.png',
          width: scale(105),
          fit: BoxFit.contain,
        ),
        SizedBox(height: scale(4)),
        Text(
          'food • speed • ease',
          style: GoogleFonts.inter(
            fontSize: scale(14),
            fontWeight: FontWeight.w500,
            color: const Color(0xFF5953CE),
          ),
        ),
      ],
    );
  }
}
