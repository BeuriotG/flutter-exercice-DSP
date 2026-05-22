import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider extends ChangeNotifier {
  List<String> _favoriteIds = [];

  List<String> get favoriteIds => _favoriteIds;

  bool isFavorite(String id) => _favoriteIds.contains(id);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteIds = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    final prefs = await SharedPreferences.getInstance();
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    await prefs.setStringList('favorites', _favoriteIds);
    notifyListeners();
  }

  Future<void> remove(String id) async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteIds.remove(id);
    await prefs.setStringList('favorites', _favoriteIds);
    notifyListeners();
  }
}
