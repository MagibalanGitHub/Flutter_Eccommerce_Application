import 'dart:convert';
import 'package:ecommers_application/models/products.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<Product> get products => [..._products];

  List<String> get categories {
    final set = <String>{'All'};
    for (final p in _products) {
      set.add(p.category);
    }
    return set.toList();
  }

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<Product> get filteredProducts {
    return _products.where((product) {
      final matchesCategory = _selectedCategory == 'All'
          ? true
          : product.category == _selectedCategory;

      final matchesSearch =
          product.title.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> loadProducts() async {
    final String response = await rootBundle.loadString('assets/products.json');
    final data = json.decode(response) as List;
    _products = data.map((item) => Product.fromJson(item)).toList();
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
