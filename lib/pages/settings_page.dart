import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = [
      'Notifications',
      'Language',
      'Privacy Policy',
      'Terms & Conditions',
      'App Version',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: settings.map((s) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
            child: ListTile(
              title: Text(s),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          );
        }).toList(),
      ),
    );
  }
}
