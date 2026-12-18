import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.changeIndex,
    required this.currentIndex,
    required this.productos,
    required this.productosFav,
  });

  final VoidCallback changeIndex;
  final int currentIndex;
  final dynamic productos;
  final dynamic productosFav;

  @override
  Widget build(BuildContext context) {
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

  Widget sectionInfo() {
    switch (currentIndex) {
      case 0:
        return TextButton(
          onPressed: () => changeIndex,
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
