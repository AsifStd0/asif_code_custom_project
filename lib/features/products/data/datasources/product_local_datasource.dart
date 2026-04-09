import 'package:asif_codes_custom/features/products/domain/entities/product.dart';

class ProductLocalDataSource {
  Future<List<Product>> loadDummyCatalog() async {
    await Future<void>.delayed(const Duration(milliseconds: 40));
    return const [
      Product(
        id: 'sku-1001',
        name: 'Canvas Tote',
        priceInUsd: 24.0,
        thumbnailUrl: '',
      ),
      Product(
        id: 'sku-1002',
        name: 'Steel Bottle 750ml',
        priceInUsd: 18.5,
        thumbnailUrl: '',
      ),
      Product(
        id: 'sku-1003',
        name: 'Desk Mat Large',
        priceInUsd: 32.0,
        thumbnailUrl: '',
      ),
    ];
  }
}
