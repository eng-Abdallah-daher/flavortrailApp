import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../data/restaurants_data.dart';
import '../models/restaurant_model.dart';
import '../providers/analytics_provider.dart';
import '../widgets/restaurant_dialog.dart';

/// شاشة الخريطة الرئيسية
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _map = MapController();
  LatLng? _manualDestination;
  bool _isMapLoading = true;

  final String apiKey =
      '5b3ce3597851110001cf62482a1520537959448fb30c5526d252e996';

  // المركز الافتراضي - البلدة القديمة في نابلس
  static const LatLng _center = LatLng(32.22, 35.26);
  
  // حدود البلدة القديمة في نابلس
  static final LatLngBounds _oldCityBounds = LatLngBounds(
    const LatLng(32.2180, 35.2580), // جنوب غرب
    const LatLng(32.2230, 35.2630), // شمال شرق
  );

  @override
  void initState() {
    super.initState();
    // إعطاء الخريطة وقت للتحميل
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isMapLoading = false;
        });
        // تثبيت الخريطة على البلدة القديمة بعد التحميل
        _clampMapToBounds();
      }
    });
  }

  // تثبيت الخريطة على الحدود
  void _clampMapToBounds() {
    final currentCenter = _map.camera.center;
    final currentZoom = _map.camera.zoom;
    
    // التحقق من أن المركز داخل الحدود
    if (!_oldCityBounds.contains(currentCenter)) {
      _map.move(_center, currentZoom);
    }
    
    // التأكد من أن الزووم محدود
    if (currentZoom < 13.0) {
      _map.move(currentCenter, 13.0);
    } else if (currentZoom > 16.0) {
      _map.move(currentCenter, 16.0);
    }
  }

  Future<void> _routeTo(LatLng destination) async {
    // يمكن إضافة منطق التوجيه هنا لاحقاً
    setState(() {
      _manualDestination = destination;
    });
  }

  List<Widget> _buildLayers() {
    final restaurants = RestaurantsData.restaurants;
    
    return [
      // طبقة الخريطة الأساسية
      TileLayer(
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        userAgentPackageName: 'com.example.flavortrail',
        maxZoom: 19,
        minZoom: 1,
        tileProvider: NetworkTileProvider(),
      ),
      // طبقة Markers للمطاعم
      MarkerLayer(
        markers: restaurants.map((restaurant) {
          return Marker(
            point: LatLng(restaurant.latitude, restaurant.longitude),
            width: 30,
            height: 30,
            child: GestureDetector(
              onTap: () {
                _showRestaurantDialog(restaurant);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          );
        }).toList(),
      ),
      // Marker للوجهة اليدوية إذا كانت موجودة
      if (_manualDestination != null)
        MarkerLayer(
          markers: [
            Marker(
              point: _manualDestination!,
              width: 50,
              height: 50,
              child: const Icon(
                Icons.location_on,
                color: Colors.blue,
                size: 50,
              ),
            ),
          ],
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final restaurants = RestaurantsData.restaurants;
    final analyticsProvider = context.watch<AnalyticsProvider>();

    // الحصول على المطاعم الأكثر مشاهدة
    final mostViewed = restaurants
        .map((r) => {
              'restaurant': r,
              'views': analyticsProvider.getViewCount(r.id),
            })
        .toList()
      ..sort((a, b) => (b['views'] as int).compareTo(a['views'] as int));

    return Scaffold(
      body: Stack(
        children: [
          // الخريطة
          FlutterMap(
            mapController: _map,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: 13.0,
              minZoom: 13.0, // تقييد الزووم الأدنى
              maxZoom: 16.0, // تقييد الزووم الأعلى
              // منع التمرير خارج الحدود
              onPositionChanged: (MapPosition position, bool hasGesture) {
                if (hasGesture) {
                  final center = position.center!;
                  // التحقق من أن المركز داخل الحدود
                  if (!_oldCityBounds.contains(center)) {
                    // إرجاع الخريطة إلى المركز المسموح
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _clampMapToBounds();
                    });
                  }
                }
              },
              // تقييد التفاعلات
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
              onLongPress: (tapPos, p) async {
                // التحقق من أن النقطة داخل الحدود
                if (_oldCityBounds.contains(p)) {
                  _manualDestination = p;
                  setState(() {});
                  await _routeTo(p);
                }
              },
            ),
            children: _buildLayers(),
          ),
          // مؤشر التحميل
          if (_isMapLoading)
            Container(
              color: Colors.white,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          // قائمة الأكثر مشاهدة
          if (mostViewed.isNotEmpty && mostViewed[0]['views'] as int > 0)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'الأكثر مشاهدة',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: mostViewed.take(5).length,
                        itemBuilder: (context, index) {
                          final item = mostViewed[index];
                          final restaurant = item['restaurant'] as RestaurantModel;
                          final views = item['views'] as int;
                          return GestureDetector(
                            onTap: () => _showRestaurantDialog(restaurant),
                            child: Container(
                              width: 200,
                              margin: const EdgeInsets.only(left: 8),
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          restaurant.thumbnail,
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              width: 60,
                                              height: 60,
                                              color: Colors.grey[300],
                                              child: const Icon(Icons.restaurant),
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              restaurant.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                              ),
                                              textDirection: TextDirection.rtl,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              '$views مشاهدة',
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey[600],
                                              ),
                                              textDirection: TextDirection.rtl,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showRestaurantDialog(RestaurantModel restaurant) {
    showDialog(
      context: context,
      builder: (context) => RestaurantDialog(restaurant: restaurant),
    );
  }
}
