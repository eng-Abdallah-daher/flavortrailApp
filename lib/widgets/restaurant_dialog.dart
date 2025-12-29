import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/restaurant_model.dart';
import '../providers/favorites_provider.dart';
import '../providers/analytics_provider.dart';
import '../data/restaurants_data.dart';

/// Dialog لعرض تفاصيل المطعم
class RestaurantDialog extends StatefulWidget {
  final RestaurantModel restaurant;

  const RestaurantDialog({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDialog> createState() => _RestaurantDialogState();
}

class _RestaurantDialogState extends State<RestaurantDialog> {
  @override
  void initState() {
    super.initState();
    // تسجيل المشاهدة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AnalyticsProvider>().recordView(widget.restaurant.id);
    });
  }

  void _shareRestaurant() {
    final text = 'تحقق من ${widget.restaurant.name}!\n${widget.restaurant.driveUrl}';
    Share.share(text);
  }

  Future<void> _openDriveUrl() async {
    final url = widget.restaurant.driveUrl;
    if (url.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'لا يوجد رابط درايف متاح',
              textDirection: TextDirection.rtl,
            ),
          ),
        );
      }
      return;
    }

    try {
      final uri = Uri.parse(url);
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'حدث خطأ: $e',
              textDirection: TextDirection.rtl,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final isFavorite = favoritesProvider.isFavorite(widget.restaurant.id);
    final similarRestaurants = RestaurantsData.getRestaurantsByCategory(
      widget.restaurant.category,
      widget.restaurant.id,
    );

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header مع Badge
            Stack(
              children: [
                // الصورة
                GestureDetector(
                  onTap: _openDriveUrl,
                  child: SizedBox(
                    height: 250,
                    width: double.infinity,
                    child: Image.network(
                      widget.restaurant.thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.restaurant, size: 64),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // Overlay مع أيقونة تشغيل
                Positioned.fill(
                  child: GestureDetector(
                    onTap: _openDriveUrl,
                    child: Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: Icon(
                          Icons.play_circle_filled,
                          color: Colors.white,
                          size: 64,
                        ),
                      ),
                    ),
                  ),
                ),
                // Badge
                if (widget.restaurant.badge != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.restaurant.badge!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ),
                // زر الإغلاق
                Positioned(
                  top: 8,
                  left: 8,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
            // المحتوى
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // اسم المطعم
                    Text(
                      widget.restaurant.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 8),
                    // الوصف
                    Text(
                      widget.restaurant.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 16),
                    // الأزرار
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                            ),
                            label: Text(isFavorite ? 'في المفضلة' : 'إضافة إلى المفضلة'),
                            onPressed: () {
                              favoritesProvider.toggleFavorite(widget.restaurant.id);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isFavorite
                                  ? Colors.red
                                  : Colors.grey[300],
                              foregroundColor: isFavorite
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.share),
                          onPressed: _shareRestaurant,
                          tooltip: 'مشاركة',
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    
                    if (similarRestaurants.isNotEmpty) ...[
                      const Text(
                        'مطاعم مشابهة',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: similarRestaurants.length,
                          itemBuilder: (context, index) {
                            final restaurant = similarRestaurants[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                                showDialog(
                                  context: context,
                                  builder: (context) => RestaurantDialog(
                                    restaurant: restaurant,
                                  ),
                                );
                              },
                              child: Container(
                                width: 200,
                                margin: const EdgeInsets.only(left: 8),
                                child: Card(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Image.network(
                                          restaurant.thumbnail,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey[300],
                                              child: const Icon(Icons.restaurant),
                                            );
                                          },
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Text(
                                          restaurant.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textDirection: TextDirection.rtl,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

