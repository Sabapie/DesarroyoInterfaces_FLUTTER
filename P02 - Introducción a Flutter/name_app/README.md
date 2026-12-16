# Flutter App

## Crear proyecto
* Crea un proyecto Flutter vacío llamado `namer_app` e instala los paquetes `english_words`, `provider` y `material_ui`.
* En `lib/main.dart`, importa los paquetes y define:
  * **`MyApp`**: `StatelessWidget` con un `ChangeNotifierProvider` para `MyAppState` y un `MaterialApp` (`'Namer App'`) con paleta basada en `Colors.deepOrange`.
  * **`MyAppState`**: extiende `ChangeNotifier` y guarda un par aleatorio (`var current = WordPair.random()`).
  * **`MyHomePage`**: `StatelessWidget` que escucha `MyAppState` y muestra un `Scaffold` con una `Column` que contiene `Text('A random idea:')` y `Text(appState.current.asLowerCase)`.

## Agregar botón
* En `MyAppState`, agrega el método `getNext()` para generar un nuevo `WordPair.random()` y llamar a `notifyListeners()`.
* En `MyHomePage`, cambia el primer texto a `'A random AWESOME idea:'` y añade al final de la `Column` un `ElevatedButton` (`'Next'`) que ejecute `appState.getNext()`.

## Darle estilo
* Extrae la visualización de la palabra a un `StatelessWidget` llamado `BigCard` (recibe `pair`). Dentro, usa `Theme.of(context)` para crear un `Card` con color primario (`colorScheme.primary`), `Padding` de `20` y el texto estilizado con `displayMedium` en color `onPrimary` (incluyendo `semanticsLabel`).
* En `MyHomePage`, elimina el texto superior, centra la `Column` vertical y horizontalmente (`Center` + `MainAxisAlignment.center`), y coloca un `SizedBox(height: 10)` entre `BigCard` y el botón `'Next'`.

## Agregar funcionalidad
* En `MyAppState`, añade la lista `var favorites = <WordPair>[]` y el método `toggleFavorite()`, que agrega o quita `current` según ya esté en la lista y llama a `notifyListeners()`.
* En `MyHomePage.build`, elige el ícono (`Icons.favorite` si `pair` está en `favorites`, o `Icons.favorite_border` si no) y agrupa en un `Row` centrado (`mainAxisSize: MainAxisSize.min`) un `ElevatedButton.icon` (`'Like'` que ejecuta `appState.toggleFavorite()`), un `SizedBox(width: 10)` y el botón `'Next'`.
 
## Riel de navegación
* Extrae el contenido actual de inicio (sin su `Scaffold`) a un `StatelessWidget` llamado `GeneratorPage` y convierte `MyHomePage` en un `StatefulWidget` con `var selectedIndex = 0` en `_MyHomePageState`.
* En `_MyHomePageState.build`, elige `Widget page` con un `switch (selectedIndex)` (`0` -> `GeneratorPage()`, `1` -> `Placeholder()`, y por defecto `UnimplementedError('no widget for $selectedIndex')`).
* Devuelve un `LayoutBuilder` con un `Scaffold` cuyo `body` sea una `Row` con un `SafeArea` y un `NavigationRail` (`extended: constraints.maxWidth >= 600`, destinos `'Home'` y `'Favorites'`, `selectedIndex: selectedIndex` y `onDestinationSelected` actualizando `selectedIndex` con `setState`), junto a un `Container` `Expanded` con color `Theme.of(context).colorScheme.primaryContainer` que muestre `page`.

## Página de favoritos
* Crea el `StatelessWidget` `FavoritesPage` escuchando `MyAppState`: si `appState.favorites.isEmpty`, muestra `Center` con `Text('No favorites yet.')`; si no, devuelve un `ListView` con un `Padding(EdgeInsets.all(20))` (`Text('You have ${appState.favorites.length} favorites:')`) y un `ListTile` (`leading: Icon(Icons.favorite)`, `title: Text(pair.asLowerCase)`) por cada `pair` en `appState.favorites`.
* En `_MyHomePageState`, cambia `case 1` del `switch (selectedIndex)` para mostrar `FavoritesPage()` en lugar de `Placeholder()`.

