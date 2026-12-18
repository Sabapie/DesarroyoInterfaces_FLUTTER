import 'package:flutter/material.dart';
import 'package:refactorization/models/product.dart';
import 'package:refactorization/widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onBrowseCatalog,
  });

  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onBrowseCatalog;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Tus favoritos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Aquí encontrarás los productos que has guardado.',
          style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
        ),
        const SizedBox(height: 22),
        if (products.isEmpty)
          _EmptyFavorites(onBrowseCatalog: onBrowseCatalog)
        else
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

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites({required this.onBrowseCatalog});

  final VoidCallback onBrowseCatalog;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE9E8F0)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.favorite_border_rounded,
            size: 48,
            color: Color(0xFFAAA9BA),
          ),
          const SizedBox(height: 12),
          const Text(
            'Todavía no tienes favoritos',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF25243A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pulsa el corazón de un producto para guardarlo aquí.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF77768A)),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onBrowseCatalog,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF5146D8),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.storefront_outlined),
            label: const Text(
              'Ir al catálogo',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
