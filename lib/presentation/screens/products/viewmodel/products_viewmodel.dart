import 'package:asif_codes_custom/features/products/domain/entities/product.dart';
import 'package:asif_codes_custom/features/products/domain/usecases/get_products_usecase.dart';
import 'package:flutter/foundation.dart';

class ProductsViewModel extends ChangeNotifier {
  ProductsViewModel(this._getProductsUseCase);

  final GetProductsUseCase _getProductsUseCase;

  List<Product> items = [];
  bool isLoading = false;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    items = await _getProductsUseCase.call();
    isLoading = false;
    notifyListeners();
  }
}
