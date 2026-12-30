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
    this.showDistance = false,
    this.onTap,
  });

  final FoodItem item;
  final HorizontalFoodCardVariant variant;
  final bool showDistance;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final orange = variant == HorizontalFoodCardVariant.orange;
    return Material(
      color: orange ? unibiteOrange : unibiteSurfaceColor(context),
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
                  width: scale(112),
                  height: scale(112),
                  child: FoodImage(asset: item.imageAsset),
                ),
              ),
              SizedBox(width: scale(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.montserrat(
                        fontSize: scale(17),
                        fontWeight: FontWeight.w800,
                        color: unibitePrimaryTextColor(context),
                      ),
                    ),
                    SizedBox(height: scale(5)),
                    Text(
                      item.vendor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: scale(13),
                        color: orange
                            ? Colors.white
                            : unibitePrimaryTextColor(context).withValues(
                                alpha: 0.68,
                              ),
                      ),
                    ),
                    SizedBox(height: scale(4)),
                    Row(
                      children: [
                        Text(
                          'RM ${item.price.toStringAsFixed(2)}',
                          style: GoogleFonts.montserrat(
                            fontSize: scale(15),
                            fontWeight: FontWeight.w800,
                            color: unibiteRed,
                          ),
                        ),
                        const Spacer(),
                        if (showDistance) ...[
                          Icon(
                            Icons.restaurant,
                            size: scale(13),
                            color: Colors.black54,
                          ),
                          SizedBox(width: scale(3)),
                          Text(
                            '${item.distanceMeters}m',
                            style: TextStyle(
                              fontSize: scale(10),
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ],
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
