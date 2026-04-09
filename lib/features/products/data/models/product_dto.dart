import 'package:asif_codes_custom/features/products/domain/entities/product.dart';

class ProductDto {
  ProductDto({
    required this.id,
    required this.name,
    required this.price,
    required this.thumbnail,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      thumbnail: json['thumbnail'] as String? ?? '',
    );
  }

  final String id;
  final String name;
  final double price;
  final String thumbnail;

  Product toEntity() {
    return Product(
      id: id,
      name: name,
      priceInUsd: price,
      thumbnailUrl: thumbnail,
    );
  }
}
