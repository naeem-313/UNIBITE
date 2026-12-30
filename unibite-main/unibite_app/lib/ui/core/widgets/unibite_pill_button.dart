import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibitePillButton extends StatelessWidget {
  const UnibitePillButton({
    super.key,
    required this.label,
    this.leading,
    this.trailing,
    this.onTap,
    this.color = unibiteOrange,
    this.textColor = Colors.black,
    this.centered = false,
  });

  final String label;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color color;
  final Color textColor;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(50),
      elevation: 3,
      shadowColor: Colors.black.withValues(alpha: 0.22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          height: scale(52),
          padding: EdgeInsets.symmetric(horizontal: scale(22)),
          child: Row(
            mainAxisAlignment: centered
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              if (leading != null) ...[
                leading!,
                SizedBox(width: scale(12)),
              ] else if (!centered)
                SizedBox(width: scale(48)),
              Expanded(
                flex: centered ? 0 : 1,
                child: Text(
                  label,
                  style: GoogleFonts.montserrat(
                    fontSize: scale(18),
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
              if (trailing != null) ...[SizedBox(width: scale(8)), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}
