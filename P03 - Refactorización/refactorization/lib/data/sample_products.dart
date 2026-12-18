import 'package:flutter/material.dart';
import 'package:refactorization/models/product.dart';

class SampleProducts {
    final List<Map<String, dynamic>> products = [
    {
      'id': 1,
      'name': 'Auriculares Studio',
      'description': 'Sonido envolvente y conexión inalámbrica.',
      'category': 'Audio',
      'price': 89.99,
      'icon': Icons.headphones_rounded,
      'color': const Color(0xFFE8E5FF),
    },
    {
      'id': 2,
      'name': 'Smartwatch Active',
      'description': 'Controla tu actividad y tus notificaciones.',
      'category': 'Wearables',
      'price': 129.90,
      'icon': Icons.watch_rounded,
      'color': const Color(0xFFE1F2EF),
    },
    {
      'id': 3,
      'name': 'Altavoz Mini',
      'description': 'Un sonido potente en un formato compacto.',
      'category': 'Audio',
      'price': 49.90,
      'icon': Icons.speaker_rounded,
      'color': const Color(0xFFFFEBD9),
    },
    {
      'id': 4,
      'name': 'Teclado Mecánico',
      'description': 'Precisión y comodidad para cada jornada.',
      'category': 'Accesorios',
      'price': 74.50,
      'icon': Icons.keyboard_rounded,
      'color': const Color(0xFFFCE4EC),
    },
  ];
  
  List<Product> getProducts() => products.map((product) {
    return Product.fromJson(product);
  }).toList();

  List<Product> getFavoriteProducts(Set<int> favoriteIds) =>
      getProducts().where((product) => favoriteIds.contains(product.id)).toList();

}