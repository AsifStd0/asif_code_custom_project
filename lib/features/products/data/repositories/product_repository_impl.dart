import 'package:asif_codes_custom/features/products/data/datasources/product_local_datasource.dart';
import 'package:asif_codes_custom/features/products/domain/entities/product.dart';
import 'package:asif_codes_custom/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._local);

  final ProductLocalDataSource _local;

  @override
  Future<List<Product>> getProducts() {
    return _local.loadDummyCatalog();
  }
}
