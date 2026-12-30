import 'package:flutter/foundation.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../data/services/location_service.dart';
import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';
import '../../../../domain/models/geo_point.dart';
import '../../../../domain/models/price_band.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required FoodRepository foodRepository,
    required LocationService locationService,
  }) : _foodRepository = foodRepository,
       _locationService = locationService;

  final FoodRepository _foodRepository;
  final LocationService _locationService;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  PriceBand? _selectedBand;
  PriceBand? get selectedBand => _selectedBand;

  FoodCategory? _category;
  FoodCategory? get category => _category;

  GeoPoint? _origin;
  GeoPoint? get origin => _origin;

  List<FoodItem> _items = const <FoodItem>[];
  List<FoodItem> get items => List.unmodifiable(_items);

  Future<void> loadForBrowse({FoodCategory? category, PriceBand? band}) async {
    _category = category;
    _selectedBand = band;
    await load();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _origin = await _locationService.currentLocation();
      if (_category != null) {
        _items = await _foodRepository.getByCategory(_category!);
      } else if (_selectedBand == null) {
        // Browse and search need the full catalog; proximity filtering could
        // hide valid matches before the user has entered a query.
        _items = await _foodRepository.getAll();
      } else if (_selectedBand != null) {
        _items = await _foodRepository.getByBand(_selectedBand);
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setBand(PriceBand? band) async {
    _selectedBand = band;
    await load();
  }

  Future<void> clearCategory() async {
    _category = null;
    await load();
  }

  double? distanceTo(FoodItem item) {
    final from = _origin;
    if (from == null) return null;
    return item.vendor.location.distanceKmTo(from);
  }
}
