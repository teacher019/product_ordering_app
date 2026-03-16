import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'package:product_ordering_app/presentation/bottom_nav/main_navigation.dart';

class ProductOrderingApp extends StatelessWidget {
  const ProductOrderingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Ordering App',
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}
