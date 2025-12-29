# دليل الإعداد السريع

## خطوات الإعداد

### 1. تثبيت التبعيات
```bash
cd flavortrail
flutter pub get
```

### 2. إعداد Google Maps API Key

#### للحصول على API Key:
1. اذهب إلى [Google Cloud Console](https://console.cloud.google.com/)
2. أنشئ مشروع جديد أو اختر مشروع موجود
3. فعّل "Maps SDK for Android" و "Maps SDK for iOS"
4. أنشئ API Key من "Credentials"
5. قيد استخدام API Key بـ Android package name (موجود في `android/app/build.gradle`)

#### إضافة API Key إلى المشروع:

**لـ Android:**
- افتح `android/app/src/main/AndroidManifest.xml`
- استبدل `YOUR_GOOGLE_MAPS_API_KEY` بمفتاح API الخاص بك

**لـ iOS (إذا كنت تطور لـ iOS):**
- افتح `ios/Runner/AppDelegate.swift`
- أضف السطر التالي في `application:didFinishLaunchingWithOptions`:
```swift
GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
```

### 3. تشغيل التطبيق
```bash
flutter run
```

## ملاحظات مهمة

- تأكد من تفعيل "Maps SDK for Android" في Google Cloud Console
- API Key يجب أن يكون مقيداً بـ package name للأمان
- التطبيق يعمل أوفلاين بالكامل (عدا الفيديوهات والصور)

## استكشاف الأخطاء

### الخريطة لا تظهر:
- تحقق من أن API Key صحيح
- تأكد من تفعيل Maps SDK في Google Cloud Console
- تحقق من أن الإنترنت متصل (للتحميل الأولي)

### الفيديوهات لا تعمل:
- تأكد من أن الإنترنت متصل
- تحقق من أن روابط الفيديو صحيحة

### قاعدة البيانات لا تعمل:
- تأكد من تثبيت `sqflite` بشكل صحيح
- قد تحتاج إلى تنظيف وإعادة بناء المشروع:
```bash
flutter clean
flutter pub get
flutter run
```

