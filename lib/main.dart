import 'package:flutter/material.dart';
import 'package:product_ordering_app/presentation/cart/providers/cart_provider.dart';
import 'package:product_ordering_app/presentation/home/providers/home_provider.dart';
import 'package:provider/provider.dart';
import 'app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const ProductOrderingApp(),
    ),
  );
}
