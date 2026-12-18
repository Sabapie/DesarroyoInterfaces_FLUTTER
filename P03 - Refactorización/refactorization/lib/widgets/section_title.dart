import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    this.changeIndex,
    required this.currentIndex,
    required this.productos,
    required this.productosFav,
  });

  final VoidCallback? changeIndex;
  final int currentIndex;
  final dynamic productos;
  final dynamic productosFav;

  @override
  Widget build(BuildContext context) {
    if (productosFav.isEmpty && currentIndex == 2) {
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
              onPressed: changeIndex,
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
                'Ir al catálogo',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
    } else {
      return Row(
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
          sectionInfo(),
        ],
      );
    }
  }

  Widget sectionInfo() {
    switch (currentIndex) {
      case 0:
        return TextButton(
          onPressed: changeIndex,
          child: const Text(
            'Ver todos',
            style: TextStyle(
              color: Color(0xFF5146D8),
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      case 1:
        return Text(
          '${productos.length} productos',
          style: const TextStyle(fontSize: 12, color: Color(0xFF858397)),
        );
      case 2:
        return Text(
          '${productosFav.length} productos',
          style: const TextStyle(fontSize: 12, color: Color(0xFF858397)),
        );
      default:
        return SizedBox();
    }
  }
}
