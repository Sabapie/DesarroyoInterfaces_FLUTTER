import 'package:flutter/material.dart';
import 'package:refactorization/data/sample_products.dart';
import 'package:refactorization/models/product.dart';
import 'package:refactorization/screens/favorites_screen.dart';
import 'package:refactorization/screens/home_screen.dart';
import 'package:refactorization/screens/products_screen.dart';
import 'package:refactorization/widgets/section_title.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5146D8)),
        scaffoldBackgroundColor: const Color(0xFFF5F5FA),
      ),
      home: const StoreApp(),
    );
  }
}

class StoreApp extends StatefulWidget {
  const StoreApp({super.key});

  @override
  State<StoreApp> createState() => _StoreAppState();
}

class _StoreAppState extends State<StoreApp> {
  final List<Product> products = SampleProducts().getProducts();
  final Set<int> favoriteIds = {2};
  int currentIndex = 0;

  void changeScreen(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  void toggleFavorite(int productId) {
    setState(() {
      if (!favoriteIds.add(productId)) {
        favoriteIds.remove(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = products
        .where((product) => favoriteIds.contains(product.id))
        .toList();

    final Widget currentScreen = switch (currentIndex) {
      0 => HomeScreen(
        products: products,
        favoriteIds: favoriteIds,
        onFavoriteToggle: toggleFavorite,
        onViewAll: () => changeScreen(1),
      ),
      1 => ProductsScreen(
        products: products,
        favoriteIds: favoriteIds,
        onFavoriteToggle: toggleFavorite,
        onViewFavorites: () => changeScreen(2),
      ),
      2 => FavoritesScreen(
        products: favoriteProducts,
        favoriteIds: favoriteIds,
        onFavoriteToggle: toggleFavorite,
        onBrowseCatalog: () => changeScreen(1),
      ),
      _ => const Center(child: Text('No se ha encontrado la pantalla.')),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(
          SectionTitle.titles[currentIndex],
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        backgroundColor: const Color(0xFFF5F5FA),
        elevation: 0,
      ),
      body: currentScreen,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: changeScreen,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE9E8FF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Catálogo',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
