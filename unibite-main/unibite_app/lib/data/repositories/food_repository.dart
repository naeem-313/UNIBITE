import '../../core/bootstrap/supabase_bootstrap.dart';
import '../../domain/models/food_category.dart';
import '../../domain/models/food_item.dart';
import '../../domain/models/geo_point.dart';
import '../../domain/models/price_band.dart';
import '../../domain/models/vendor.dart';
import '../models/food_item_api.dart';
import '../services/local_food_service.dart';

class FoodRepository {
  FoodRepository({required LocalFoodService foodService})
    : _foodService = foodService;

  final LocalFoodService _foodService;
  List<FoodItem>? _cache;

  Future<List<FoodItem>> getAll() async {
    final cached = _cache;
    if (cached != null) return cached;

    if (SupabaseBootstrap.isReady) {
      try {
        final rows = await SupabaseBootstrap.client
            .from('food_items')
            .select(
              'id, name, price, image_asset, description, tags, rating, '
              'vendors!inner(id, name, address, phone, latitude, longitude)',
            )
            .eq('is_active', true)
            .eq('vendors.is_active', true)
            .order('name');
        final remoteItems = rows
            .map((row) => _mapRemoteToDomain(row as Map<String, dynamic>))
            .toList(growable: false);
        if (remoteItems.isNotEmpty) return _cache = remoteItems;
      } catch (_) {
        // Keep the bundled catalog available when Supabase is offline or empty.
      }
    }

    final raw = await _foodService.fetchCatalog();
    return _cache = raw.map(_mapToDomain).toList(growable: false);
  }

  Future<List<FoodItem>> getByBand(PriceBand? band) async {
    final all = await getAll();
    return band == null
        ? all
        : all.where((f) => f.priceBand == band).toList(growable: false);
  }

  Future<List<FoodItem>> getByIds(List<String> ids) async {
    final all = await getAll();
    final byId = {for (final f in all) f.id: f};
    return [
      for (final id in ids)
        if (byId[id] != null) byId[id]!,
    ];
  }

  Future<List<FoodItem>> getByCategory(FoodCategory category) async {
    final all = await getAll();
    return all.where((f) => f.category == category).toList(growable: false);
  }

  Future<List<FoodItem>> getNearby(
    GeoPoint origin, {
    PriceBand? band,
    double maxKm = 5.0,
  }) async {
    final items = await getByBand(band);
    final ranked = [
      for (final f in items)
        if (f.vendor.location.distanceKmTo(origin) <= maxKm)
          (f, f.vendor.location.distanceKmTo(origin)),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    return [for (final r in ranked) r.$1];
  }
}

FoodItem _mapToDomain(FoodItemApi api) => FoodItem(
  id: api.id,
  name: api.name,
  price: api.price,
  imageAsset: api.imageAsset,
  tags: api.tags,
  description: api.description,
  rating: api.rating,
  distanceMeters: api.distanceMeters,
  vendor: Vendor(
    id: api.vendorName.toLowerCase().replaceAll(' ', '_'),
    name: api.vendorName,
    location: GeoPoint(latitude: api.lat, longitude: api.lng),
  ),
);

FoodItem _mapRemoteToDomain(Map<String, dynamic> row) {
  final vendor = Map<String, dynamic>.from(row['vendors'] as Map);
  final rawTags = row['tags'];
  return FoodItem(
    id: row['id'] as String,
    name: row['name'] as String,
    price: (row['price'] as num).toDouble(),
    imageAsset: row['image_asset'] as String,
    description: row['description'] as String?,
    tags: rawTags is List
        ? rawTags.map((tag) => tag.toString()).toList(growable: false)
        : const <String>[],
    rating: (row['rating'] as num?)?.toDouble() ?? 4.5,
    vendor: Vendor(
      id: vendor['id'] as String,
      name: vendor['name'] as String,
      address: vendor['address'] as String?,
      phone: vendor['phone'] as String?,
      location: GeoPoint(
        latitude: (vendor['latitude'] as num).toDouble(),
        longitude: (vendor['longitude'] as num).toDouble(),
      ),
    ),
  );
}
