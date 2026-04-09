import 'package:asif_codes_custom/presentation/screens/home/home_page.dart';
import 'package:asif_codes_custom/presentation/screens/products/products_page.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String home = '/';
  static const String products = '/products';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case products:
        return MaterialPageRoute(builder: (_) => const ProductsPage());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
