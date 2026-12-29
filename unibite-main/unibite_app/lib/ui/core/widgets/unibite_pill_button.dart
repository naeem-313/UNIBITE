import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibitePillButton extends StatelessWidget {
  const UnibitePillButton({
    super.key,
    required this.label,
    this.leading,
    this.onTap,
  });

  final String label;
  final Widget? leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Material(
      color: const Color(0xFFE8E8E8),
      borderRadius: BorderRadius.circular(50),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: SizedBox(
          height: scale(56),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[leading!, SizedBox(width: scale(8))],
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: scale(18),
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
