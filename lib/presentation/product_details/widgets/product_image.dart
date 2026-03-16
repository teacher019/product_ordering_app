import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      color: Colors.orange.shade100,
      child: const Icon(
        Icons.shopping_bag,
        size: 120,
        color: Colors.white,
      ),
    );
  }
}
