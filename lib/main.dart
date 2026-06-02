import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const ModenoApp());
}

class ModenoApp extends StatelessWidget {
  const ModenoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MODENO',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashPage(),
    );
  }
}
