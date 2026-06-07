import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'presentation/pages/home_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Portfolio',
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}
