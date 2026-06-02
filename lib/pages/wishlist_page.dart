import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/product_card.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        centerTitle: true,
      ),

      body: AppData.wishlist.isEmpty
          ? const Center(
        child: Text(
          'Your wishlist is empty',
          style: TextStyle(fontSize: 18),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: AppData.wishlist.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: .66,
        ),
        itemBuilder: (_, i) {
          final product = AppData.wishlist[i];

          return Dismissible(
            key: ValueKey(product),
            direction: DismissDirection.endToStart,
            onDismissed: (_) {
              setState(() {
                AppData.wishlist.remove(product);
              });
            },
            child: ProductCard(product: product),
          );
        },
      ),
    );
  }
}