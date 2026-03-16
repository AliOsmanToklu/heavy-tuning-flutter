import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  static const routeName = '/detail';
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Urun Detayi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const ColoredBox(
                    color: Colors.white,
                    child: Center(
                      child: Icon(Icons.image_not_supported_outlined, size: 42),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            product.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${product.brand} - ${product.category}',
            style: const TextStyle(color: Color(0xFF667085)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                '${product.price.toStringAsFixed(2)} EUR',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 14),
              const Icon(Icons.star_rounded, color: Color(0xFFFFB547), size: 18),
              const SizedBox(width: 4),
              Text(product.rating.toStringAsFixed(1)),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Aciklama',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: const TextStyle(height: 1.45),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Kataloga Don'),
          ),
        ],
      ),
    );
  }
}
