import 'food_category.dart';
import 'price_band.dart';
import 'vendor.dart';

class FoodItem {
  const FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.vendor,
    this.description,
    this.tags = const <String>[],
    this.rating = 4.5,
    this.distanceMeters = 300,
  });

  final String id;
  final String name;
  final double price;
  final String imageAsset;
  final Vendor vendor;
  final String? description;
  final List<String> tags;
  final double rating;
  final int distanceMeters;

  PriceBand get priceBand => PriceBand.fromPrice(price);
  FoodCategory? get category => FoodCategory.fromTags(tags);
}
