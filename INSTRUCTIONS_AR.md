# تعليمات استخدام التطبيق

## نظرة عامة

تطبيق Flutter كامل باللغة العربية يعرض خريطة تفاعلية للمطاعم في البلدة القديمة في نابلس.

## الميزات الرئيسية

### 1. الخريطة التفاعلية
- خريطة Google Maps ثابتة على البلدة القديمة في نابلس
- Markers لكل مطعم
- لا يمكن التنقل خارج حدود البلدة القديمة
- قائمة "الأكثر مشاهدة" في الأعلى

### 2. الفيديو مع Hints
- عند الضغط على أي Marker، يفتح Dialog مع فيديو
- تظهر نقاط Hint في أوقات محددة داخل الفيديو
- اضغط على النقطة لرؤية نص الـ Hint
- كل Hint له:
  - `startSecond`: ثانية البداية
  - `endSecond`: ثانية النهاية
  - `x, y`: الموضع (نسبة مئوية)
  - `hintText`: النص بالعربي

### 3. المفضلة
- أضف مطاعم إلى المفضلة
- حفظ محلي باستخدام SQLite
- صفحة خاصة لعرض المفضلة
- إمكانية الإزالة

### 4. المتجر
- كل مطعم يحتوي على متجر صغير
- منتجات ثابتة (static)
- عرض الأسعار والصور

### 5. الميزات التسويقية
- **شارة (Badge)**: عرض خصومات أو عروض خاصة
- **مشاركة**: شارك المطعم عبر واتساب
- **الأكثر مشاهدة**: يعتمد على عدد مرات الفتح
- **مقترحات مشابهة**: مطاعم من نفس الفئة
- **نقاط الولاء**: نقطة واحدة لكل مطعم تفتحه

### 6. الإعدادات
- تبديل الوضع الليلي/النهاري
- عرض نقاط الولاء
- نبذة عن التطبيق

## هيكل البيانات

### RestaurantModel
```dart
{
  id: String,
  name: String,
  description: String,
  latitude: double,
  longitude: double,
  videoUrl: String,
  thumbnail: String,
  category: String,
  badge: String? (اختياري),
  hints: List<HintModel>,
  products: List<ProductModel>
}
```

### HintModel
```dart
{
  startSecond: int,
  endSecond: int,
  x: double (0-100),
  y: double (0-100),
  hintText: String
}
```

### ProductModel
```dart
{
  id: String,
  name: String,
  description: String,
  price: double,
  imageUrl: String
}
```

## إضافة مطاعم جديدة

لإضافة مطعم جديد، افتح `lib/data/restaurants_data.dart` وأضف:

```dart
RestaurantModel(
  id: '7',
  name: 'اسم المطعم',
  description: 'الوصف',
  latitude: 32.2211,
  longitude: 35.2606,
  videoUrl: 'رابط الفيديو',
  thumbnail: 'رابط الصورة',
  category: 'الفئة',
  badge: 'الشارة (اختياري)',
  hints: [
    HintModel(
      startSecond: 5,
      endSecond: 10,
      x: 30.0,
      y: 40.0,
      hintText: 'نص الـ Hint',
    ),
  ],
  products: [
    ProductModel(
      id: 'p13',
      name: 'اسم المنتج',
      description: 'الوصف',
      price: 25.0,
      imageUrl: 'رابط الصورة',
    ),
  ],
),
```

## التخصيص

### تغيير الألوان
في `lib/main.dart`، غيّر `seedColor`:
```dart
seedColor: const Color(0xFF8B4513), // لونك المفضل
```

### تغيير حدود الخريطة
في `lib/screens/map_screen.dart`، غيّر `_oldCityBounds`:
```dart
static const LatLngBounds _oldCityBounds = LatLngBounds(
  southwest: LatLng(32.2180, 35.2580),
  northeast: LatLng(32.2230, 35.2630),
);
```

## استكشاف الأخطاء

### المشكلة: الخريطة لا تظهر
**الحل**: 
- تحقق من Google Maps API Key
- تأكد من تفعيل Maps SDK في Google Cloud Console

### المشكلة: الفيديوهات لا تعمل
**الحل**:
- تحقق من اتصال الإنترنت
- تحقق من صحة روابط الفيديو

### المشكلة: قاعدة البيانات لا تعمل
**الحل**:
```bash
flutter clean
flutter pub get
flutter run
```

## ملاحظات مهمة

1. **التطبيق أوفلاين**: جميع البيانات محلية (عدا الفيديوهات والصور)
2. **لا حاجة لـ API**: كل شيء static (عدا Google Maps)
3. **RTL**: التطبيق يدعم العربية بالكامل
4. **SQLite**: المفضلة محفوظة محلياً
5. **SharedPreferences**: Analytics ونقاط الولاء محفوظة محلياً

## الدعم

للمساعدة أو الاستفسارات، راجع:
- `README.md` - نظرة عامة
- `SETUP.md` - دليل الإعداد

