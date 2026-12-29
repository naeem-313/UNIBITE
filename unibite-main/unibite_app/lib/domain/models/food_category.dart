enum FoodCategory {
  local('LOCAL'),
  western('WESTERN'),
  drinks('DRINKS'),
  breadDessert('BREAD & DESSERT');

  const FoodCategory(this.label);

  final String label;

  static FoodCategory? fromTags(List<String> tags) {
    if (tags.any(_drinks.contains)) return FoodCategory.drinks;
    if (tags.any(_western.contains)) return FoodCategory.western;
    if (tags.any(_breadDessert.contains)) return FoodCategory.breadDessert;
    if (tags.any(_local.contains)) return FoodCategory.local;
    return null;
  }

  static const _local = {'malaysian', 'indonesian', 'indian'};
  static const _western = {'western', 'pasta'};
  static const _drinks = {'drinks', 'coffee'};
  static const _breadDessert = {'bread', 'dessert', 'pretzel'};
}
