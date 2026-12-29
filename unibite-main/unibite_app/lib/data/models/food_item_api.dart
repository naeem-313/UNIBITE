class FoodItemApi {
  const FoodItemApi({
    required this.id,
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.vendorName,
    required this.lat,
    required this.lng,
    this.tags = const <String>[],
    this.description,
    this.rating = 4.5,
    this.distanceMeters = 300,
  });

  final String id;
  final String name;
  final double price;
  final String imageAsset;
  final String vendorName;
  final double lat;
  final double lng;
  final List<String> tags;
  final String? description;
  final double rating;
  final int distanceMeters;

  factory FoodItemApi.fromJson(Map<String, dynamic> json) => FoodItemApi(
    id: json['id'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toDouble(),
    imageAsset: json['imageAsset'] as String,
    vendorName: json['vendorName'] as String,
    lat: (json['lat'] as num).toDouble(),
    lng: (json['lng'] as num).toDouble(),
    tags: (json['tags'] as List?)?.cast<String>() ?? const <String>[],
    description: json['description'] as String?,
    rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
    distanceMeters: (json['distanceMeters'] as num?)?.toInt() ?? 300,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'price': price,
    'imageAsset': imageAsset,
    'vendorName': vendorName,
    'lat': lat,
    'lng': lng,
    'tags': tags,
    'description': description,
    'rating': rating,
    'distanceMeters': distanceMeters,
  };
}
