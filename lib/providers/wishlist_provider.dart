import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  void toggleWishlist(Product product) {
    final isExist = _items.contains(product);
    if (isExist) {
      _items.remove(product);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }

  bool isWishlisted(Product product) {
    return _items.contains(product);
  }
}
