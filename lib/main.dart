
import 'package:flutter/material.dart';
import 'data/portfolio_data.dart';
import 'pages/portfolio_page.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: labels['appTitle']!,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.purple,
        ),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const PortfolioPage(),
    );
  }
}
