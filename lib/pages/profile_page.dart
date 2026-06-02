import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import 'login_page.dart';
import 'orders_page.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menu = [
      (Icons.shopping_bag_outlined, 'My Orders', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersPage()))),
      (Icons.location_on_outlined, 'Address Book', () {}),
      (Icons.credit_card, 'Payment Methods', () {}),
      (Icons.workspace_premium_outlined, 'M Club Points', () {}),
      (Icons.settings_outlined, 'Settings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()))),
      (Icons.help_outline, 'Help & Support', () {}),
      (Icons.info_outline, 'About Us', () {}),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.border)),
            child: Row(
              children: [
                const CircleAvatar(radius: 34, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400')),
                const SizedBox(width: 14),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Ahmed Alaa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('ahmedalaa@email.com', style: TextStyle(color: AppColors.textMuted)),
                ])),
                IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [Color(0xFFB88A5A), Color(0xFF5A3A22)]),
            ),
            child: const Row(
              children: [
                Expanded(child: Text('M Club Member\nGold Level', style: TextStyle(fontWeight: FontWeight.bold))),
                Icon(Icons.stars, color: Colors.white),
                SizedBox(width: 8),
                Text('2,450 Points'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...menu.map((item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
            child: ListTile(
              leading: Icon(item.$1, color: AppColors.primary),
              title: Text(item.$2),
              trailing: const Icon(Icons.chevron_right),
              onTap: item.$3,
            ),
          )),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
            onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (_) => false),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
