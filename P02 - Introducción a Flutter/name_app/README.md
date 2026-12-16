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
## Agregar favoritos
* En `MyAppState`, añade la lista `var favorites = <WordPair>[]` y el método `toggleFavorite()`, que agrega o quita `current` según ya esté en la lista y llama a `notifyListeners()`.
* En `MyHomePage.build`, elige el ícono (`Icons.favorite` si `pair` está en `favorites`, o `Icons.favorite_border` si no) y agrupa en un `Row` centrado (`mainAxisSize: MainAxisSize.min`) un `ElevatedButton.icon` (`'Like'` que ejecuta `appState.toggleFavorite()`), un `SizedBox(width: 10)` y el botón `'Next'`.