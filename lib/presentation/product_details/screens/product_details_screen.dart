import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';
import '../widgets/product_action_bar.dart';
import '../widgets/product_image.dart';
import '../widgets/product_info.dart';


class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
      ),
      body: Column(
        children: [
          ProductImage(),
          ProductInfo(product: product),
          const Spacer(),
          ProductActionBar(product: product),

        ],
      ),
    );
  }
}
