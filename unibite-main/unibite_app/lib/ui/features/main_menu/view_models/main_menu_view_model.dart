import 'package:flutter/foundation.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';

class MenuTile {
  const MenuTile({required this.imageAsset, this.foodId, this.category});

  final String imageAsset;
  final String? foodId;
  final FoodCategory? category;
}

class MainMenuViewModel extends ChangeNotifier {
  MainMenuViewModel({required FoodRepository foodRepository})
    : _foodRepository = foodRepository;

  final FoodRepository _foodRepository;

  static const suggestionIds = [
    'nasi_lemak_ayam',
    'zus_americano',
    'ayam_gepuk',
    'mixue_sundae',
  ];

  static const recommendedIds = ['zus_americano', 'ayam_gepuk'];

  static const hotDealIds = ['naan_cheese', 'chicken_chop'];

  static const categoryTiles = <MenuTile>[
    MenuTile(
      imageAsset: 'assets/food/rm1_10/kuih_muih.jpeg',
      foodId: 'kuih_muih',
      category: FoodCategory.local,
    ),
    MenuTile(
      imageAsset: 'assets/food/rm10_20/zus_coffee_-_spanish_latte.jpeg',
      foodId: 'zus_spanish_latte',
      category: FoodCategory.drinks,
    ),
    MenuTile(
      imageAsset: 'assets/food/rm20_30/burger_set.jpeg',
      foodId: 'burger_set',
      category: FoodCategory.western,
    ),
    MenuTile(
      imageAsset: 'assets/food/rm10_20/zuss_bread.jpeg',
      foodId: 'zuss_bread',
      category: FoodCategory.breadDessert,
    ),
  ];

  bool _loading = true;
  bool get loading => _loading;

  List<FoodItem> _suggestions = const [];
  List<FoodItem> get suggestions => _suggestions;

  List<FoodItem> _recommended = const [];
  List<FoodItem> get recommended => _recommended;

  List<FoodItem> _hotDeals = const [];
  List<FoodItem> get hotDeals => _hotDeals;

  Map<String, FoodItem> _byId = const {};

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _suggestions = await _foodRepository.getByIds(suggestionIds);
    _recommended = await _foodRepository.getByIds(recommendedIds);
    _hotDeals = await _foodRepository.getByIds(hotDealIds);
    final all = await _foodRepository.getAll();
    _byId = {for (final f in all) f.id: f};
    _loading = false;
    notifyListeners();
  }

  FoodItem? foodFor(MenuTile tile) {
    final id = tile.foodId;
    if (id == null) return null;
    return _byId[id];
  }

  FoodItem? foodById(String id) => _byId[id];
}
