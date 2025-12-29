import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/analytics_provider.dart';
import 'screens/map_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/quiz_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => AnalyticsProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'نابلس - البلدة القديمة',
            debugShowCheckedModeBanner: false,
            // RTL Support
            locale: const Locale('ar', 'SA'),
            supportedLocales: const [
              Locale('ar', 'SA'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
            // Theme
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                // زيتي أساسي مع لمسة بيجية في الخلفية
                seedColor: const Color(0xFF4C513A),
                brightness: Brightness.light,
              ),
              scaffoldBackgroundColor: const Color(0xFFF2E7D5), // بيجي ناعم
              cardColor: Colors.white,
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF4C513A),
                foregroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
              ),
              navigationBarTheme: const NavigationBarThemeData(
                backgroundColor: Color(0xFF4C513A),
                indicatorColor: Color(0xFFF2E7D5),
                iconTheme: WidgetStatePropertyAll(
                  IconThemeData(color: Colors.white),
                ),
                labelTextStyle: WidgetStatePropertyAll(
                  TextStyle(color: Colors.white),
                ),
              ),
              cardTheme: CardTheme(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
              ),
              fontFamily: 'Cairo', // خط عربي (يمكن إضافة خط مخصص)
              textTheme: const TextTheme(
                displayLarge: TextStyle(fontFamily: 'Cairo'),
                displayMedium: TextStyle(fontFamily: 'Cairo'),
                displaySmall: TextStyle(fontFamily: 'Cairo'),
                headlineLarge: TextStyle(fontFamily: 'Cairo'),
                headlineMedium: TextStyle(fontFamily: 'Cairo'),
                headlineSmall: TextStyle(fontFamily: 'Cairo'),
                titleLarge: TextStyle(fontFamily: 'Cairo'),
                titleMedium: TextStyle(fontFamily: 'Cairo'),
                titleSmall: TextStyle(fontFamily: 'Cairo'),
                bodyLarge: TextStyle(fontFamily: 'Cairo'),
                bodyMedium: TextStyle(fontFamily: 'Cairo'),
                bodySmall: TextStyle(fontFamily: 'Cairo'),
                labelLarge: TextStyle(fontFamily: 'Cairo'),
                labelMedium: TextStyle(fontFamily: 'Cairo'),
                labelSmall: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFFF2E7D5),
                secondary: Color(0xFFF2E7D5),
                surface: Color(0xFF262A1C),
                background: Color(0xFF171A10),
                onPrimary: Color(0xFF171A10),
                onSurface: Color(0xFFF2E7D5),
              ),
              scaffoldBackgroundColor: const Color(0xFF171A10),
              cardColor: const Color(0xFF262A1C),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF171A10),
                foregroundColor: Color(0xFFF2E7D5),
                elevation: 0,
              ),
              navigationBarTheme: const NavigationBarThemeData(
                backgroundColor: Color(0xFF262A1C),
                indicatorColor: Color(0xFFF2E7D5),
                iconTheme: WidgetStatePropertyAll(
                  IconThemeData(color: Color(0xFF171A10)),
                ),
                labelTextStyle: WidgetStatePropertyAll(
                  TextStyle(color: Color(0xFFF2E7D5)),
                ),
              ),
              cardTheme: CardTheme(
                color: const Color(0xFF262A1C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
              ),
              fontFamily: 'Cairo',
              textTheme: const TextTheme(
                displayLarge: TextStyle(fontFamily: 'Cairo'),
                displayMedium: TextStyle(fontFamily: 'Cairo'),
                displaySmall: TextStyle(fontFamily: 'Cairo'),
                headlineLarge: TextStyle(fontFamily: 'Cairo'),
                headlineMedium: TextStyle(fontFamily: 'Cairo'),
                headlineSmall: TextStyle(fontFamily: 'Cairo'),
                titleLarge: TextStyle(fontFamily: 'Cairo'),
                titleMedium: TextStyle(fontFamily: 'Cairo'),
                titleSmall: TextStyle(fontFamily: 'Cairo'),
                bodyLarge: TextStyle(fontFamily: 'Cairo'),
                bodyMedium: TextStyle(fontFamily: 'Cairo'),
                bodySmall: TextStyle(fontFamily: 'Cairo'),
                labelLarge: TextStyle(fontFamily: 'Cairo'),
                labelMedium: TextStyle(fontFamily: 'Cairo'),
                labelSmall: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            home: const WelcomeScreen(),
          );
        },
      ),
    );
  }
}

/// الشاشة الرئيسية مع Bottom Navigation
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MapScreen(),
    const FavoritesScreen(),
    const QuizScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'الخريطة',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'المفضلة',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'الاختبار',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }
}
