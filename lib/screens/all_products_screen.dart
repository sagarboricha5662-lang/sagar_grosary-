import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../utils/app_colors.dart';

class AllProductsScreen extends StatefulWidget {
  final String? categorySlug;
  final String? categoryName;

  const AllProductsScreen({super.key, this.categorySlug, this.categoryName});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  String _sortBy = 'default'; // default, price_low, price_high, rating

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (widget.categorySlug != null) {
        Provider.of<ProductProvider>(
          context,
          listen: false,
        ).fetchProductsByCategory(widget.categorySlug!);
      } else {
        Provider.of<ProductProvider>(context, listen: false).fetchProducts();
      }
    });
  }

  void _sortProducts(List products) {
    if (_sortBy == 'price_low') {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'price_high') {
      products.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sortBy == 'rating') {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName ?? 'All Products'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                _sortBy = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'default', child: Text('Default')),
              const PopupMenuItem(
                value: 'price_low',
                child: Text('Price: Low to High'),
              ),
              const PopupMenuItem(
                value: 'price_high',
                child: Text('Price: High to Low'),
              ),
              const PopupMenuItem(value: 'rating', child: Text('Top Rated')),
            ],
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error.isNotEmpty) {
            return Center(child: Text('Error: ${provider.error}'));
          }

          final products = List.from(provider.products);
          _sortProducts(products);

          return MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            padding: const EdgeInsets.all(10),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          );
        },
      ),
    );
  }
}
