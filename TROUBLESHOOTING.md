# استكشاف الأخطاء وحلها

## مشاكل البناء (Build Issues)

### 1. مشكلة `compileSdkVersion is not specified`

**الخطأ:**
```
compileSdkVersion is not specified. Please add it to build.gradle
```

**الحل:**
تم إصلاح هذه المشكلة في `android/app/build.gradle`:
- تم تعيين `compileSdk = 35`
- تم تعيين `targetSdk = 35`
- تم تعيين `minSdk = 21`

### 2. مشكلة `flutter_plugin_android_lifecycle requires Android SDK version 35`

**الخطأ:**
```
Warning: The plugin flutter_plugin_android_lifecycle requires Android SDK version 35 or higher.
```

**الحل:**
تم تحديث `compileSdk` و `targetSdk` إلى 35 في `android/app/build.gradle`.

### 3. مشكلة `Could not get unknown property 'flutter'`

**الخطأ:**
```
Could not get unknown property 'flutter' for extension 'android'
```

**الحل:**
تم استبدال `flutter.compileSdkVersion` بقيمة مباشرة `35` في `build.gradle`.

### 4. مشاكل Java Version

**الخطأ:**
مشاكل في التوافق مع Java 8.

**الحل:**
تم تحديث Java إلى الإصدار 17:
```gradle
compileOptions {
    sourceCompatibility = JavaVersion.VERSION_17
    targetCompatibility = JavaVersion.VERSION_17
}
```

## خطوات إصلاح المشاكل

### 1. تنظيف المشروع
```bash
cd flavortrail
flutter clean
```

### 2. إعادة تثبيت التبعيات
```bash
flutter pub get
```

### 3. إعادة بناء المشروع
```bash
flutter run
```

## إذا استمرت المشاكل

### 1. حذف مجلدات البناء
```bash
cd flavortrail
flutter clean
rm -rf android/.gradle
rm -rf android/app/build
rm -rf android/build
```

### 2. تحديث Flutter
```bash
flutter upgrade
```

### 3. التحقق من إصدار Android SDK
- تأكد من تثبيت Android SDK 35 في Android Studio
- افتح Android Studio > SDK Manager
- تأكد من تثبيت Android SDK Platform 35

### 4. تحديث Gradle
إذا استمرت المشاكل، قد تحتاج إلى تحديث Gradle:
- افتح `android/gradle/wrapper/gradle-wrapper.properties`
- تأكد من استخدام إصدار Gradle 8.3 أو أحدث

## مشاكل أخرى محتملة

### مشكلة Google Maps API Key
إذا لم تظهر الخريطة:
1. تأكد من إضافة API Key في `AndroidManifest.xml`
2. تأكد من تفعيل Maps SDK في Google Cloud Console
3. تحقق من أن API Key مقيد بـ package name

### مشكلة قاعدة البيانات
إذا لم تعمل المفضلة:
```bash
flutter clean
flutter pub get
flutter run
```

### مشكلة الفيديوهات
- تأكد من اتصال الإنترنت
- تحقق من صحة روابط الفيديو في `restaurants_data.dart`

## مشاكل تشغيل الويب (Web Launch Issues)

### 1. مشكلة `Failed to launch browser after 3 tries`

**الخطأ:**
```
Failed to launch browser after 3 tries. Command used to launch it: ...
```

**الحلول:**

#### الحل 1: استخدام web-server mode
```bash
flutter run -d web-server
```
ثم افتح المتصفح يدوياً على العنوان الذي سيظهر (مثل `http://localhost:PORT`)

#### الحل 2: استخدام Edge بدلاً من Chrome
```bash
flutter run -d edge
```

#### الحل 3: إغلاق جميع نوافذ Chrome
- أغلق جميع نوافذ Chrome المفتوحة
- تحقق من Task Manager للتأكد من عدم وجود عمليات Chrome قيد التشغيل
- حاول مرة أخرى

#### الحل 4: تحديث Chrome
- تأكد من استخدام أحدث إصدار من Chrome
- افتح Chrome > Settings > About Chrome للتحقق من التحديثات

#### الحل 5: تنظيف Flutter cache
```bash
flutter clean
flutter pub get
flutter run -d web-server
```

#### الحل 6: استخدام Chrome DevTools يدوياً
```bash
flutter run -d web-server --web-port=8080
```
ثم افتح Chrome يدوياً على `http://localhost:8080`

## ملاحظات

- تأكد من استخدام Java 17 أو أحدث
- تأكد من تثبيت Android SDK 35
- تأكد من تحديث Android Studio إلى آخر إصدار
- للويب: استخدم `-d web-server` إذا فشل Chrome في التشغيل التلقائي

