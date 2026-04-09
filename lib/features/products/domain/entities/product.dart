class Product {
  const Product({
    required this.id,
    required this.name,
    required this.priceInUsd,
    required this.thumbnailUrl,
  });

  final String id;
  final String name;
  final double priceInUsd;
  final String thumbnailUrl;
}
