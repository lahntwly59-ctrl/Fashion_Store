import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/product_card.dart';

class ProductsPage extends StatelessWidget {
  final String category;
  const ProductsPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final items = AppData.products.where((p) => p.category == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: items.isEmpty ? AppData.products.length : items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: .66),
        itemBuilder: (_, i) => ProductCard(product: items.isEmpty ? AppData.products[i] : items[i]),
      ),
    );
  }
}
