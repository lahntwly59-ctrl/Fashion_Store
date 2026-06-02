import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../data/app_data.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsPage> createState() =>
      _ProductDetailsPageState();
}

class _ProductDetailsPageState
    extends State<ProductDetailsPage> {

  String? size;
  String? color;

  @override
  void initState() {
    super.initState();

    size = widget.product.sizes.first;
    color = widget.product.colors.first;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Details'),
        centerTitle: true,
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(18),

        child: FilledButton.icon(
          onPressed: () {

            AppData.cart.add(
              CartItem(
                product: p,
                size: size!,
                color: color!,
                quantity: 1,
              ),
            );

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Added to cart'),
              ),
            );
          },

          icon: const Icon(
            Icons.shopping_bag_outlined,
          ),

          label: const Text('Add to Cart'),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),

        children: [

          // PRODUCT IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(28),

            child: Image.network(
              p.image,
              height: 380,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 18),

          // PRODUCT NAME
          Text(
            p.name,

            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // PRICE
          Row(
            children: [

              Text(
                '\$${p.price.toStringAsFixed(2)}',

                style: const TextStyle(
                  fontSize: 24,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 10),

              Text(
                '\$${p.oldPrice.toStringAsFixed(2)}',

                style: const TextStyle(
                  color: AppColors.textMuted,
                  decoration:
                  TextDecoration.lineThrough,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // COLORS
          const Text(
            'Color',

            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Wrap(
            spacing: 10,

            children: p.colors.map(
                  (c) {
                return ChoiceChip(
                  label: Text(c),

                  selected: color == c,

                  onSelected: (_) {
                    setState(() {
                      color = c;
                    });
                  },
                );
              },
            ).toList(),
          ),

          const SizedBox(height: 18),

          // SIZE
          const Text(
            'Size',

            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Wrap(
            spacing: 10,

            children: p.sizes.map(
                  (s) {
                return ChoiceChip(
                  label: Text(s),

                  selected: size == s,

                  onSelected: (_) {
                    setState(() {
                      size = s;
                    });
                  },
                );
              },
            ).toList(),
          ),

          const SizedBox(height: 18),

          // DESCRIPTION
          const Text(
            'Description',

            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            p.description,

            style: const TextStyle(
              color: AppColors.textMuted,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 18),

          // INFO BOX
          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.border,
              ),
            ),

            child: const Row(
              children: [

                Icon(
                  Icons.workspace_premium_outlined,
                  color: AppColors.primary,
                ),

                SizedBox(width: 12),

                Expanded(
                  child: Text(
                    'Premium quality, easy returns, and fast delivery.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}