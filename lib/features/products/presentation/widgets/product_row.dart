import 'package:asif_codes_custom/features/products/domain/entities/product.dart';
import 'package:flutter/material.dart';

class ProductRow extends StatelessWidget {
  const ProductRow({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(product.name),
      subtitle: Text(product.id),
      trailing: Text('\$${product.priceInUsd.toStringAsFixed(2)}'),
    );
  }
}
