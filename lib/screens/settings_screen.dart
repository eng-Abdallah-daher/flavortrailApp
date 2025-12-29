import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/analytics_provider.dart';
import 'nfc_reader_screen.dart';
import 'nfc_write_restaurant_screen.dart';

/// شاشة الإعدادات
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final analyticsProvider = context.watch<AnalyticsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // الوضع الليلي
          Card(
            child: ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text(
                'الوضع الليلي',
                textDirection: TextDirection.rtl,
              ),
              trailing: Switch(
                value: themeProvider.themeMode == ThemeMode.dark,
                onChanged: (value) {
                  themeProvider.toggleTheme();
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          // NFC Reader
          Card(
            child: ListTile(
              leading: const Icon(Icons.nfc),
              title: const Text(
                'قراءة بطاقة NFC',
                textDirection: TextDirection.rtl,
              ),
              subtitle: const Text(
                'قَرّب البطاقة من خلف الجهاز لعرض البيانات',
                textDirection: TextDirection.rtl,
              ),
              trailing: const Icon(Icons.arrow_back_ios_new),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const NfcReaderScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // NFC Writer
          Card(
            child: ListTile(
              leading: const Icon(Icons.edit),
              title: const Text(
                'برمجة بطاقة NFC بمطعم',
                textDirection: TextDirection.rtl,
              ),
              subtitle: const Text(
                'اختر مطعماً واكتب الـ ID الخاص به على البطاقة',
                textDirection: TextDirection.rtl,
              ),
              trailing: const Icon(Icons.arrow_back_ios_new),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const NfcWriteRestaurantScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // نقاط الولاء
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.stars, color: Colors.amber),
                      const SizedBox(width: 8),
                      const Text(
                        'نقاط الولاء',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${analyticsProvider.loyaltyPoints} نقطة',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'كل مرة تفتح فيها مطعماً، تحصل على نقطة واحدة!',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // نبذة عن التطبيق
          Card(
            child: ExpansionTile(
              leading: const Icon(Icons.info),
              title: const Text(
                'نبذة عن التطبيق',
                textDirection: TextDirection.rtl,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'تطبيق خريطة تفاعلية للبلدة القديمة في نابلس',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'اكتشف أفضل المطاعم في البلدة القديمة في نابلس من خلال خريطة تفاعلية. شاهد فيديوهات عن كل مطعم، واحصل على معلومات مفيدة أثناء المشاهدة، وأضف المطاعم المفضلة لديك إلى قائمة المفضلة.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'الإصدار: 1.0.0',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

