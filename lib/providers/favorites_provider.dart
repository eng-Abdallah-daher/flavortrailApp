import 'package:flutter/material.dart';
import '../database/database_helper.dart';

/// Provider لإدارة المفضلة
class FavoritesProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => _favoriteIds;

  FavoritesProvider() {
    _loadFavorites();
  }

  /// تحميل المفضلة من قاعدة البيانات
  Future<void> _loadFavorites() async {
    final favorites = await _dbHelper.getAllFavorites();
    _favoriteIds.clear();
    _favoriteIds.addAll(favorites);
    notifyListeners();
  }

  /// إضافة مطعم إلى المفضلة
  Future<void> addFavorite(String restaurantId) async {
    if (!_favoriteIds.contains(restaurantId)) {
      await _dbHelper.addFavorite(restaurantId);
      _favoriteIds.add(restaurantId);
      notifyListeners();
    }
  }

  /// إزالة مطعم من المفضلة
  Future<void> removeFavorite(String restaurantId) async {
    if (_favoriteIds.contains(restaurantId)) {
      await _dbHelper.removeFavorite(restaurantId);
      _favoriteIds.remove(restaurantId);
      notifyListeners();
    }
  }

  /// التحقق من وجود مطعم في المفضلة
  bool isFavorite(String restaurantId) {
    return _favoriteIds.contains(restaurantId);
  }

  /// تبديل حالة المفضلة
  Future<void> toggleFavorite(String restaurantId) async {
    if (isFavorite(restaurantId)) {
      await removeFavorite(restaurantId);
    } else {
      await addFavorite(restaurantId);
    }
  }
}

