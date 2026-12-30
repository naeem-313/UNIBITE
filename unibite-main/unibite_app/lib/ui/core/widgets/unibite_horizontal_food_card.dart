import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/models/food_item.dart';
import '../layout/unibite_layout.dart';
import 'food_image.dart';

enum HorizontalFoodCardVariant { white, orange }

class UnibiteHorizontalFoodCard extends StatelessWidget {
  const UnibiteHorizontalFoodCard({
    super.key,
    required this.item,
    required this.variant,
    this.onTap,
  });

  final FoodItem item;
  final HorizontalFoodCardVariant variant;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final orange = variant == HorizontalFoodCardVariant.orange;
    return Material(
      color: orange ? unibiteOrange : Colors.white,
      borderRadius: BorderRadius.circular(scale(18)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(scale(18)),
        child: Padding(
          padding: EdgeInsets.all(scale(9)),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(scale(13)),
                child: SizedBox(
                  width: scale(86),
                  height: scale(78),
                  child: FoodImage(asset: item.imageAsset),
                ),
              ),
              SizedBox(width: scale(11)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.montserrat(
                        fontSize: scale(13),
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: scale(5)),
                    Text(
                      item.vendor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: scale(10), color: Colors.black54),
                    ),
                    SizedBox(height: scale(4)),
                    Text(
                      'RM ${item.price.toStringAsFixed(2)}',
                      style: GoogleFonts.montserrat(
                        fontSize: scale(12),
                        fontWeight: FontWeight.w800,
                        color: unibiteRed,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: scale(13)),
            ],
          ),
        ),
      ),
    );
  }
}
