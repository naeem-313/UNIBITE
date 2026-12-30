import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteViewMoreButton extends StatelessWidget {
  const UnibiteViewMoreButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Material(
      color: unibiteSurfaceColor(context),
      borderRadius: BorderRadius.circular(50),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: scale(48),
            vertical: scale(14),
          ),
          child: Text(
            'view more',
            style: GoogleFonts.archivoBlack(
              fontSize: scale(18),
              color: unibiteOrange,
            ),
          ),
        ),
      ),
    );
  }
}
