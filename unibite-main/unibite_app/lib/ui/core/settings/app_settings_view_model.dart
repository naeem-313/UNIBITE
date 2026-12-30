import 'package:flutter/foundation.dart';

class AppSettingsViewModel extends ChangeNotifier {
  String _language = 'English';
  bool _isDarkMode = false;
  final Set<String> _favouriteIds = {
    'chicken_chop',
    'ayam_gepuk',
    'zus_spanish_latte',
    'burger_set',
  };

  String get language => _language;
  bool get isDarkMode => _isDarkMode;
  List<String> get favouriteIds => List.unmodifiable(_favouriteIds);

  bool isFavourite(String id) => _favouriteIds.contains(id);

  void toggleFavourite(String id) {
    if (!_favouriteIds.add(id)) _favouriteIds.remove(id);
    notifyListeners();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setLanguage(String language) {
    if (_language == language) return;
    _language = language;
    notifyListeners();
  }
}
