import 'dart:convert';

import '../models/product.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

List<Product> parseProducts(String responseBody) {
  final List<dynamic> parsed = jsonDecode(responseBody);

  return parsed
      .map((json) => Product.fromJson(json))
      .toList();
}

Future<List<Product>> loadProducts() async {
  final jsonString = await rootBundle.loadString(
    'assets/products.json',
  );

  return compute(parseProducts, jsonString);
}