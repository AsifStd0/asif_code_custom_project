import 'package:asif_codes_custom/features/products/data/datasources/product_local_datasource.dart';
import 'package:asif_codes_custom/features/products/data/repositories/product_repository_impl.dart';
import 'package:asif_codes_custom/features/products/domain/usecases/get_products_usecase.dart';
import 'package:asif_codes_custom/features/products/presentation/widgets/product_row.dart';
import 'package:asif_codes_custom/presentation/screens/products/viewmodel/products_viewmodel.dart';
import 'package:flutter/material.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late final ProductsViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    final ds = ProductLocalDataSource();
    final repo = ProductRepositoryImpl(ds);
    final useCase = GetProductsUseCase(repo);
    _viewModel = ProductsViewModel(useCase)..load();
    _viewModel.addListener(_rebuild);
  }

  @override
  void dispose() {
    _viewModel.removeListener(_rebuild);
    _viewModel.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: _viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _viewModel.items.length,
              itemBuilder: (context, index) {
                return ProductRow(product: _viewModel.items[index]);
              },
            ),
    );
  }
}
