import 'package:flutter/material.dart';

import '../layout/unibite_layout.dart';
import 'food_image.dart';

class UnibiteFoodTile extends StatelessWidget {
  const UnibiteFoodTile({
    super.key,
    required this.imageAsset,
    this.onTap,
    this.height,
    this.borderRadius = 22.0,
    this.shadowColor,
    this.shadowOffset = const Offset(0, 4),
    this.shadowBlurRadius = 8.0,
  });

  final String imageAsset;
  final VoidCallback? onTap;
  final double? height;
  final double borderRadius;
  final Color? shadowColor;
  final Offset shadowOffset;
  final double shadowBlurRadius;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final resolvedShadowColor =
        shadowColor ?? Colors.black.withValues(alpha: 0.15);

    Widget tile = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(scale(borderRadius)),
        boxShadow: [
          BoxShadow(
            color: resolvedShadowColor,
            offset: Offset(scale(shadowOffset.dx), scale(shadowOffset.dy)),
            blurRadius: scale(shadowBlurRadius),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(scale(borderRadius)),
        child: FoodImage(asset: imageAsset),
      ),
    );

    if (height != null) {
      tile = SizedBox(height: scale(height!), child: tile);
    }

    if (onTap != null) {
      tile = GestureDetector(onTap: onTap, child: tile);
    }

    return tile;
  }
}
