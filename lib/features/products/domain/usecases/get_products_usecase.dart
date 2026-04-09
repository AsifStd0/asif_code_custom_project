import 'package:asif_codes_custom/features/products/domain/entities/product.dart';
import 'package:asif_codes_custom/features/products/domain/repositories/product_repository.dart';

class GetProductsUseCase {
  GetProductsUseCase(this._repository);

  final ProductRepository _repository;

  Future<List<Product>> call() {
    return _repository.getProducts();
  }
}
