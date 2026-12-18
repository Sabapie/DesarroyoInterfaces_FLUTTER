import 'package:flutter/material.dart';
import 'package:refactorization/models/product.dart';
import 'package:refactorization/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onViewFavorites,
  });

  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onViewFavorites;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Todos los productos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Encuentra el producto que mejor se adapta a ti.',
          style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onViewFavorites,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF5146D8),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.favorite_border_rounded),
          label: const Text(
            'Ver mis favoritos',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 22),
        ...products.map(
          (product) => CardWidget(
            isFavorite: favoriteIds.contains(product.id),
            product: product,
            onFavoriteToggle: () => onFavoriteToggle(product.id),
          ),
        ),
      ],
    );
  }
}
