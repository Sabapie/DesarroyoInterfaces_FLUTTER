import 'package:flutter/material.dart';
import 'package:refactorization/models/product.dart';
import 'package:refactorization/widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onViewAll,
  });

  final List<Product> products;
  final Set<int> favoriteIds;
  final ValueChanged<int> onFavoriteToggle;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Hola, bienvenido',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Descubre productos para tu día a día.',
          style: TextStyle(fontSize: 15, color: Color(0xFF77768A)),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFE9E8FF),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'La tecnología que\nva contigo',
                style: TextStyle(
                  fontSize: 23,
                  height: 1.15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25243A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Encuentra tus próximos productos favoritos.',
                style: TextStyle(fontSize: 14, color: Color(0xFF65647A)),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onViewAll,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF5146D8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.storefront_outlined),
                label: const Text(
                  'Explorar catálogo',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Productos destacados',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25243A),
              ),
            ),
            TextButton(
              onPressed: onViewAll,
              child: const Text(
                'Ver todos',
                style: TextStyle(
                  color: Color(0xFF5146D8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...products.take(2).map(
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
