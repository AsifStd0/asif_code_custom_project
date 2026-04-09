import 'dart:convert';

import 'package:asif_codes_custom/features/products/data/models/product_dto.dart';

class SampleProductsJsonDataSource {
  static const String _payload = '''
[
  {"id":"json-2001","name":"JSON Sample A","price":9.99,"thumbnail":""},
  {"id":"json-2002","name":"JSON Sample B","price":14.5,"thumbnail":""}
]
''';

  Future<List<ProductDto>> loadFromEmbeddedJson() async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final list = jsonDecode(_payload) as List<dynamic>;
    return list
        .map((e) => ProductDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
