import 'package:flutter/material.dart';

class FoodImage extends StatelessWidget {
  const FoodImage({super.key, required this.asset, this.fit = BoxFit.cover});

  final String asset;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: fit,
      errorBuilder: (_, _, _) => ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        child: const Center(child: Icon(Icons.image_not_supported_outlined)),
      ),
    );
  }
}
