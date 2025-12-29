# تطبيق خريطة البلدة القديمة في نابلس

تطبيق Flutter تفاعلي يعرض خريطة للمطاعم في البلدة القديمة في نابلس مع فيديوهات تفاعلية ونظام Hints.

## المميزات

- 🗺️ خريطة تفاعلية ثابتة على البلدة القديمة في نابلس
- 🎥 فيديوهات تفاعلية لكل مطعم مع نظام Hints
- ⭐ نظام المفضلة باستخدام SQLite
- 📊 Analytics محلي لتتبع المشاهدات
- 🎁 نظام نقاط الولاء
- 🛒 متجر صغير داخل كل مطعم
- 📱 دعم الوضع الليلي والنهاري
- 🌙 واجهة عربية 100% مع دعم RTL

## المتطلبات

- Flutter 3.0 أو أعلى
- Dart 3.0 أو أعلى
- Google Maps API Key (للخريطة)

## التثبيت

1. استنسخ المشروع:
```bash
cd flavortrail
```

2. ثبت التبعيات:
```bash
flutter pub get
```

3. أضف Google Maps API Key:
   - افتح `android/app/src/main/AndroidManifest.xml`
   - استبدل `YOUR_GOOGLE_MAPS_API_KEY` بمفتاح API الخاص بك
   - للحصول على مفتاح API: https://console.cloud.google.com/

4. شغل التطبيق:
```bash
flutter run
```

## هيكل المشروع

```
lib/
├── data/
│   └── restaurants_data.dart      # البيانات الثابتة للمطاعم
├── database/
│   └── database_helper.dart       # SQLite helper للمفضلة
├── models/
│   ├── hint_model.dart            # نموذج Hint
│   ├── product_model.dart         # نموذج المنتج
│   └── restaurant_model.dart      # نموذج المطعم
├── providers/
│   ├── analytics_provider.dart    # Provider للـ Analytics
│   ├── favorites_provider.dart    # Provider للمفضلة
│   └── theme_provider.dart        # Provider للوضع الليلي
├── screens/
│   ├── favorites_screen.dart      # شاشة المفضلة
│   ├── map_screen.dart            # شاشة الخريطة
│   └── settings_screen.dart       # شاشة الإعدادات
├── utils/
│   └── analytics_helper.dart      # مساعد Analytics
├── widgets/
│   ├── product_card.dart          # بطاقة المنتج
│   ├── restaurant_dialog.dart     # Dialog المطعم
│   └── video_player_with_hints.dart # مشغل الفيديو مع Hints
└── main.dart                      # نقطة البداية
```

## الاستخدام

### الخريطة
- افتح التطبيق لرؤية الخريطة مع جميع المطاعم
- اضغط على أي Marker لفتح تفاصيل المطعم

### الفيديو مع Hints
- عند فتح مطعم، سيظهر فيديو
- ستظهر نقاط Hint في أوقات محددة
- اضغط على النقطة لرؤية نص الـ Hint

### المفضلة
- اضغط على "إضافة إلى المفضلة" لحفظ مطعم
- شاهد جميع المفضلة في تبويب "المفضلة"

### نقاط الولاء
- كل مرة تفتح فيها مطعماً، تحصل على نقطة واحدة
- شاهد نقاطك في صفحة الإعدادات

## التبعيات

- `provider`: State Management
- `google_maps_flutter`: الخريطة
- `video_player` & `chewie`: مشغل الفيديو
- `sqflite`: قاعدة البيانات المحلية
- `shared_preferences`: التخزين المحلي
- `share_plus`: المشاركة

## ملاحظات

- التطبيق يعمل أوفلاين بالكامل (باستثناء الفيديوهات والصور)
- جميع البيانات ثابتة ومخزنة محلياً
- لا حاجة لـ API خارجي (عدا Google Maps)

## الترخيص

هذا المشروع مفتوح المصدر.
