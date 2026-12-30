import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteLabeledField extends StatelessWidget {
  const UnibiteLabeledField({
    super.key,
    required this.label,
    this.controller,
    this.keyboardType,
    this.readOnly = false,
  });

  final String label;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.archivoBlack(
            fontSize: scale(16),
            letterSpacing: 1,
            color: unibiteOrange,
          ),
        ),
        SizedBox(height: scale(8)),
        Container(
          height: scale(56),
          decoration: BoxDecoration(
            color: unibiteSurfaceColor(context),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: scale(20)),
          alignment: Alignment.center,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            readOnly: readOnly,
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
            ),
            style: GoogleFonts.inter(fontSize: scale(16), color: Colors.black),
          ),
        ),
      ],
    );
  }
}
