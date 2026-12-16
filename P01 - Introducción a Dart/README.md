# Práctica 01: Configuración del entorno y primeros pasos con Dart

## 1. Preparación del entorno y repositorio
* **Repositorio:** Creación de repositorio exclusivo en GitHub (`https://github.com/Sabapie/DesarroyoInterfaces_FLUTTER`).
* **Entorno:** Configuración de Windows, Visual Studio Code y SDK de Flutter/Dart.
* **Incidencias:** *(Anotar aquí si tuviste algún problema de instalación/PATH y cómo lo resolviste, o poner "Sin incidencias").*

---

## 2. Desarrollo: Tutorial *Dart Getting Started*

### Lección 1: Configuración, proyecto CLI y primer programa
* **SDK:** Verificar versión con `dart --version`. Dart SDK version: 3.13.2 (stable) (Tue Aug 25 01:01:12 2026 -0700) on "windows_x64"
* **Proyecto:** Crear carpeta y proyecto consola con `mkdir dartpedia && cd dartpedia && dart create cli`.
* **Ejecución:** Entrar en `cli` y ejecutar `dart run` (`Hello world: 42!`).
* **Modificación:** En `bin/cli.dart` (punto de entrada en apps CLI, a diferencia de `lib/main.dart` en Flutter), eliminar el `import` inicial y cambiar `print(...)` por `print('Hello, Dart!');`. Volver a ejecutar `dart run`.

### Lección 2: Comandos `help`, `version` y `search`
* **Variables y control de flujo:** `const` (valor fijo en compilación) vs `final` (asignación única en ejecución). Interpolación de cadenas con `$version`. Control con `if`/`else if` (`arguments.isEmpty`, `arguments.first`, `printUsage()`).
* **Null safety y listas:** Tipo nullable `List<String>?`. Extraer argumentos posteriores con `arguments.sublist(1)` y operador ternario (`? :`).
* **Entrada por consola (`dart:io`):** `stdin.readLineSync() ?? ''` (operador *null-coalescing* `??` para evitar nulos) y `arguments.join(' ')` para unir palabras en el título del artículo.
* **Pruebas:** `dart bin/cli.dart version`, `help`, `search Dart Programming` y `search` (pidiendo texto por consola).

### Lección 3: Peticiones HTTP y programación asíncrona
* **Dependencia:** Añadir `http: ^1.4.0` en `pubspec.yaml` y ejecutar `dart pub get`. Importar con `import 'package:http/http.dart' as http;`.
* **Asíncronía (`Future`, `async`/`await`):** `Future<String> getWikipediaArticle(String articleTitle) async` construye la URL con `Uri.https('en.wikipedia.org', '/api/rest_v1/page/summary/$articleTitle')`, espera `await http.get(url)` y devuelve `response.body` si `statusCode == 200` (o un mensaje de error si falla).
* **Validación y comando `wikipedia`:** Marcar `searchWikipedia` como `async`, salir con `return` si la entrada de `stdin` es `null` o vacía, llamar a `await getWikipediaArticle(...)` y cambiar el comando en `main` de `search` a `wikipedia`.
* **Pruebas:** `dart run bin/cli.dart wikipedia "Dart_(programming_language)"` y `dart run bin/cli.dart wikipedia`.

### Lección 4: Crear paquete local `command_runner` y refactorizar `cli`
* **Paquete local:** En `/dartpedia`, crear con `dart create -t package command_runner`.
* **Clase `CommandRunner`:** Exponer `src/command_runner_base.dart` desde `lib/command_runner.dart` (`library;` + `export`). Implementar `CommandRunner` con `Future<void> run(List<String> input) async`. Actualizar `example/command_runner_example.dart` y borrar `test/command_runner_test.dart`.
* **Dependencia local:** En `cli/pubspec.yaml`, añadir `publish_to: none` y en `dependencies` incluir `command_runner` con `path: ../command_runner`. Ejecutar `dart pub get` en `cli`.
* **Refactorización:** En `cli/bin/cli.dart`, marcar `main` como `async`, instanciar `CommandRunner()`, ejecutar `await runner.run(arguments)` y eliminar la lógica antigua (`printUsage`, `searchWikipedia`, `getWikipediaArticle`). Probar con `dart run bin/cli.dart wikipedia Computer_programming`.

### Lección 5: Modelos de opciones y resultados de argumentos (`Option`, `ArgResults`)
* **Enum `OptionType`:** En `command_runner/lib/src/arguments.dart`, define `enum OptionType { flag, option }` para distinguir *flags* booleanos de opciones con valor.
* **Clase `Option`:** Campos `final` (`name`, `type`, y opcionales `help`, `abbr`, `defaultValue`, `valueHelp`), constructor con parámetros nombrados (`required this.type`) y *getter* `usage` que formatea la ayuda con o sin abreviatura (`abbr`).
* **Clase `ArgResults`:** Guarda `command`, `commandArg` y el mapa `options` (`Map<Option, Object?>`), con métodos `flag(...)` (usando `.where(...)` y cast `as bool`), `hasOption(...)` (`.any(...)`) y `getOption(...)` que devuelve un *record* con nombre `({Option option, Object? input})`.
* **Exportación y prueba:** Exportar `src/arguments.dart` en `lib/command_runner.dart` y probar instanciando `Option` en `cli/bin/cli.dart` con `dart run bin/cli.dart`.

### Lección 6: Jerarquía `CliElement`/`Command`, `CommandRunner` y `HelpCommand`
* **Clase abstracta `CliElement` y `Option`:** En `command_runner/lib/src/arguments.dart`, `CliElement` define contrato común (`name`, `help`, `defaultValue`, `valueHelp`, `usage`). `Option` extiende `CliElement` con `@override`.
* **Clase abstracta `Command` y `ArgResults`:** `Command` extiende `CliElement`, expone `options` (`UnmodifiableSetView<Option>`), permite registrar con `addFlag` y `addOption`, declara `FutureOr<Object?> run(ArgResults args)` y tiene `late CommandRunner runner`. `ArgResults.command` pasa de `String?` a `Command?`.
* **`CommandRunner` y `HelpCommand`:** `CommandRunner` (`src/command_runner_base.dart`) gestiona comandos (`addCommand`, `parse`, `run` con `!` tras comprobar `!= null` y *getter* `usage`). `HelpCommand` (`src/help_command.dart`) extiende `Command`, añade *flag* `verbose` y opción `command`, y construye la ayuda recorriendo `runner.commands`. Exportar todo en `lib/command_runner.dart`.
* **Uso en `cli/bin/cli.dart`:** Registrar `HelpCommand()` con cascada (`..addCommand(...)`) y ejecutar `run(arguments)`. Probar con `dart run bin/cli.dart help` (pasando siempre un argumento en este punto).

### Lección 7: Manejo de errores y `ArgumentException`
* **Excepción personalizada:** Crear `command_runner/lib/src/exceptions.dart` con `ArgumentException` extendiendo `FormatException` (campos `command` y `argumentName`) y exportarlo en `lib/command_runner.dart`.
* **Validación en `parse`:** Lanzar `ArgumentException` ante comandos desconocidos, múltiples comandos, opciones desconocidas (`firstWhere` + `orElse`), opciones sin valor (o seguidas de `-`) y más de un argumento posicional. Auxiliar `_removeDash` para quitar `-`/`--`.
* **`onError` y `try`/`catch`:** En `CommandRunner`, añadir callback opcional `onError` y envolver `run` en `try`/`on Exception catch` usando `rethrow` si no hay `onError` (para conservar el *stack trace*).
* **Uso y prueba:** Pasar `onError` en `cli/bin/cli.dart` (relanzar `Error`, imprimir `Exception`) y probar con `dart run bin/cli.dart invalid_command`.

### Lección 8: Colores ANSI, *enhanced enum* y extensión sobre `String`
* **Salida retardada y *enhanced enum*:** En `command_runner/lib/src/console.dart`, `write` imprime línea a línea con retardo (`Future.delayed` + `stdout.write`). `ConsoleColor` usa RGB (`r`, `g`, `b`), constructor `const` y códigos ANSI (`enableForeground`, `enableBackground`, `reset`, `applyForeground`, `applyBackground`).
* **Extensión `TextRenderUtils`:** Añade *getters* de color (`errorText`, `instructionText`, `titleText`) y `splitLinesByLength(int length)` con `StringBuffer` sobre `String`.
* **Exportación y ejemplo:** Exportar `src/console.dart` en `lib/command_runner.dart`. Implementar `PrettyEcho` (`echo`) en `example/command_runner_example.dart` (usando `switch` con `i % 3` y lanzando `ArgumentException` si falta argumento) y probar con `dart run example/command_runner_example.dart echo "hello world goodbye"`.

### Lección 9: Ayuda detallada en `HelpCommand` y *callback* `onOutput`
* **`HelpCommand` mejorado:** En `command_runner/lib/src/help_command.dart`, usar `StringBuffer` en `run` para soportar flag `verbose` y opción `command` (con desestructuración de *record* `var (:option, :input)` y `ArgumentException` si no existe). Añadir `_renderCommandVerbose` con colores (`titleText`, `instructionText`), detalles del argumento y opciones.
* ***Callback* `onOutput`:** En `command_runner_base.dart`, añadir `FutureOr<void> Function(String)? onOutput` al constructor y a `run` (usando `await onOutput!(...)` o `print` por defecto).
* **Uso y prueba:** Pasar `onOutput` con `await write(output)` en `cli/bin/cli.dart` y probar con `dart run bin/cli.dart help --verbose`.

### Lección 10: *Workspace* multi-paquete, JSON y modelos de datos (`wikipedia`)
* **Paquete y *workspace*:** Crear `wikipedia` con `dart create wikipedia` y borrar `wikipedia/bin`. Configurar *workspace* en la raíz (`pubspec.yaml` con `workspace:` y `name: _`) y añadir `resolution: workspace` en `cli`, `command_runner` y `wikipedia`. Ejecutar `dart pub get` en la raíz.
* **JSON y *pattern matching*:** `jsonDecode` convierte JSON a mapas o listas; se transforman en modelos tipados con constructores `factory ...fromJson` y *pattern matching* (`switch` con casos para `description` opcional en `Summary`, `if case` en `TitlesSet`, desestructuración de `MapEntry` y `toJson`/`listFromJson` en `Article`, y *list pattern* con comodín `_` en `SearchResults` / `SearchResult`).

### Lección 11: Pruebas unitarias de deserialización JSON (`package:test`)
* **Dependencia y datos:** Verificar `test` en `dev_dependencies` de `wikipedia/pubspec.yaml` (`dart pub get` si se añade). Crear `wikipedia/test/test_data/` con `dart_lang_summary.json`, `cat_extract.json` y `open_search_response.json`.
* **Pruebas en `wikipedia/test/model_test.dart`:** Usar `group`, `test` (asíncrono con `await File(...).readAsString()` y `jsonDecode`) y `expect` para validar `Summary.fromJson`, `Article.listFromJson` y `SearchResults.fromJson` (con `greaterThan(1)`).
* **Ejecución:** Ejecutar `dart test` desde `wikipedia`.

### Lección 12: [Título]
* *(Pendiente)*

### Lección 13: [Título]
* *(Pendiente)*