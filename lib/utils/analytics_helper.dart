import 'package:shared_preferences/shared_preferences.dart';

/// مساعد Analytics محلي لحفظ عدد مرات فتح كل مطعم
class AnalyticsHelper {
  static const String _viewCountPrefix = 'view_count_';
  static const String _loyaltyPointsKey = 'loyalty_points';

  /// زيادة عدد المشاهدات لمطعم
  static Future<void> incrementViewCount(String restaurantId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_viewCountPrefix$restaurantId';
    final currentCount = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, currentCount + 1);
  }

  /// الحصول على عدد المشاهدات لمطعم
  static Future<int> getViewCount(String restaurantId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_viewCountPrefix$restaurantId';
    return prefs.getInt(key) ?? 0;
  }

  /// الحصول على جميع المطاعم مرتبة حسب المشاهدات
  static Future<Map<String, int>> getAllViewCounts() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    final viewCounts = <String, int>{};

    for (final key in keys) {
      if (key.startsWith(_viewCountPrefix)) {
        final restaurantId = key.replaceFirst(_viewCountPrefix, '');
        final count = prefs.getInt(key) ?? 0;
        viewCounts[restaurantId] = count;
      }
    }

    return viewCounts;
  }

  /// إضافة نقاط ولاء
  static Future<void> addLoyaltyPoints(int points) async {
    final prefs = await SharedPreferences.getInstance();
    final currentPoints = prefs.getInt(_loyaltyPointsKey) ?? 0;
    await prefs.setInt(_loyaltyPointsKey, currentPoints + points);
  }

  /// الحصول على نقاط الولاء
  static Future<int> getLoyaltyPoints() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_loyaltyPointsKey) ?? 0;
  }

  /// إعادة تعيين نقاط الولاء
  static Future<void> resetLoyaltyPoints() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loyaltyPointsKey);
  }
}

