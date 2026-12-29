import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';

class UnibiteInfoSection extends StatelessWidget {
  const UnibiteInfoSection({
    super.key,
    required this.heading,
    this.body,
    this.bullets = const [],
  });

  final String heading;
  final String? body;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final bodyStyle = GoogleFonts.inter(
      fontSize: scale(14),
      height: 1.45,
      color: Colors.black,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: GoogleFonts.archivoBlack(
            fontSize: scale(15),
            color: unibiteOrange,
          ),
        ),
        if (body != null) ...[
          SizedBox(height: scale(6)),
          Text(body!, style: bodyStyle),
        ],
        if (bullets.isNotEmpty) ...[
          SizedBox(height: scale(6)),
          ...bullets.map(
            (item) => Padding(
              padding: EdgeInsets.only(left: scale(8), bottom: scale(4)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ', style: bodyStyle),
                  Expanded(child: Text(item, style: bodyStyle)),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
