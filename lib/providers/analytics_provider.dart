import 'package:flutter/material.dart';
import '../utils/analytics_helper.dart';

/// Provider لإدارة Analytics ونقاط الولاء
class AnalyticsProvider with ChangeNotifier {
  Map<String, int> _viewCounts = {};
  int _loyaltyPoints = 0;

  Map<String, int> get viewCounts => _viewCounts;
  int get loyaltyPoints => _loyaltyPoints;

  AnalyticsProvider() {
    _loadData();
  }

  /// تحميل البيانات
  Future<void> _loadData() async {
    _viewCounts = await AnalyticsHelper.getAllViewCounts();
    _loyaltyPoints = await AnalyticsHelper.getLoyaltyPoints();
    notifyListeners();
  }

  /// تسجيل مشاهدة مطعم
  Future<void> recordView(String restaurantId) async {
    await AnalyticsHelper.incrementViewCount(restaurantId);
    await AnalyticsHelper.addLoyaltyPoints(1);
    await _loadData();
  }

  /// الحصول على عدد المشاهدات لمطعم
  int getViewCount(String restaurantId) {
    return _viewCounts[restaurantId] ?? 0;
  }

  /// الحصول على نقاط الولاء
  int getLoyaltyPoints() {
    return _loyaltyPoints;
  }
}

