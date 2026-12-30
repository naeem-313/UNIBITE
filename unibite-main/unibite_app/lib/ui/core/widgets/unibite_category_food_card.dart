import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../layout/unibite_layout.dart';
import 'food_image.dart';

class UnibiteCategoryFoodCard extends StatelessWidget {
  const UnibiteCategoryFoodCard({
    super.key,
    required this.imageAsset,
    required this.name,
    this.onTap,
    this.borderRadius = 22.0,
  });

  final String imageAsset;
  final String name;
  final VoidCallback? onTap;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    Widget card = Container(
      decoration: BoxDecoration(
        color: unibiteIsDark(context)
            ? unibiteDarkSurfaceRaised
            : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(scale(borderRadius)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            offset: Offset(0, scale(4)),
            blurRadius: scale(8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(scale(borderRadius)),
                topRight: Radius.circular(scale(borderRadius)),
              ),
              child: FoodImage(asset: imageAsset),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              vertical: scale(12),
              horizontal: scale(8),
            ),
            decoration: BoxDecoration(
              color: unibiteIsDark(context)
                  ? unibiteDarkSurfaceRaised
                  : const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(scale(borderRadius)),
                bottomRight: Radius.circular(scale(borderRadius)),
              ),
            ),
            child: Text(
              name.toUpperCase(),
              textAlign: TextAlign.center,
              style: GoogleFonts.archivoBlack(
                fontSize: scale(13),
                height: 1.2,
                color: unibitePrimaryTextColor(context),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      card = GestureDetector(onTap: onTap, child: card);
    }

    return card;
  }
}
