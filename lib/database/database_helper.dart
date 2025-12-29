import 'package:shared_preferences/shared_preferences.dart';

/// مساعد لحفظ المفضلة باستخدام shared_preferences (يعمل على جميع المنصات بما فيها الويب)
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static const String _favoritesKey = 'favorites_list';

  DatabaseHelper._init();

  /// إضافة مطعم إلى المفضلة
  Future<int> addFavorite(String restaurantId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getAllFavorites();
    
    if (!favorites.contains(restaurantId)) {
      favorites.add(restaurantId);
      await prefs.setStringList(_favoritesKey, favorites);
      return 1;
    }
    return 0;
  }

  /// إزالة مطعم من المفضلة
  Future<int> removeFavorite(String restaurantId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getAllFavorites();
    
    if (favorites.remove(restaurantId)) {
      await prefs.setStringList(_favoritesKey, favorites);
      return 1;
    }
    return 0;
  }

  /// التحقق من وجود مطعم في المفضلة
  Future<bool> isFavorite(String restaurantId) async {
    final favorites = await getAllFavorites();
    return favorites.contains(restaurantId);
  }

  /// الحصول على جميع المفضلة
  Future<List<String>> getAllFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];
    return favorites;
  }

  /// إغلاق قاعدة البيانات (ليس ضرورياً مع shared_preferences)
  Future<void> close() async {
    // لا حاجة لإغلاق shared_preferences
  }
}

