import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';

class ProductInfo extends StatelessWidget {
  final ProductModel product;

  const ProductInfo({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '৳ ${product.price}',
            style: const TextStyle(
              fontSize: 20,
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.orange, size: 18),
              const SizedBox(width: 4),
              Text('${product.rating} Rating'),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'This is a high quality product suitable for daily use. '
                'Built with premium materials and reliable performance.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
