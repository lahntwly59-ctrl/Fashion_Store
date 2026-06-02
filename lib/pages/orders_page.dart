import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      ('#MD1028', 'Processing', 124.97),
      ('#MD0977', 'Shipped', 69.99),
      ('#MD0881', 'Delivered', 189.98),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: orders.length,
        itemBuilder: (_, i) {
          final o = orders[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
            child: Row(
              children: [
                const Icon(Icons.receipt_long_outlined, color: AppColors.primary),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(o.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(o.$2, style: const TextStyle(color: AppColors.textMuted)),
                ])),
                Text('\$${o.$3.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }
}
