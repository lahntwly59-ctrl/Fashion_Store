import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import 'main_navigation_page.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 54, backgroundColor: AppColors.primary, child: Icon(Icons.check, size: 54, color: Colors.black)),
            const SizedBox(height: 24),
            const Text('Order Placed!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text('Your order has been placed successfully. You can track it from My Orders.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted, height: 1.6)),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainNavigationPage()), (_) => false),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
