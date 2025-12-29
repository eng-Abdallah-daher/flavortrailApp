import 'hint_model.dart';
import 'product_model.dart';

/// نموذج المطعم الرئيسي
class RestaurantModel {
  final String id;
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String thumbnail;
  final String category;
  final String? badge; // مثل "خصم 20%" أو "عرض اليوم"
  final List<HintModel> hints;
  final List<ProductModel> products;  // منتجات المتجر
  final String driveUrl;
  RestaurantModel({
    required this.id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.thumbnail,
    required this.category,
    required this.driveUrl,
    this.badge,
    required this.hints,
    required this.products,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'] as String,
      name: json['name'] as String,
      driveUrl: json['driveUrl'] as String,
      description: json['description'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      thumbnail: json['thumbnail'] as String,
      category: json['category'] as String,
      badge: json['badge'] as String?,
      hints: (json['hints'] as List<dynamic>)
          .map((hint) => HintModel.fromJson(hint as Map<String, dynamic>))
          .toList(),
      products: (json['products'] as List<dynamic>?)
          ?.map((product) =>
              ProductModel.fromJson(product as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'driveUrl': driveUrl,
      'thumbnail': thumbnail,
      'category': category,
      'badge': badge,
      'hints': hints.map((hint) => hint.toJson()).toList(),
      'products': products.map((product) => product.toJson()).toList(),
    };
  }
}

