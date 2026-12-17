# ACTIVIDAD: REFACTORIZACIÓN DE UNA APLICACIÓN FLUTTER

**Proyecto:** TechStore – Tienda de productos tecnológicos  
**Duración:** 50 minutos  
**Modalidad:** Individual

## 1. Objetivo de la actividad

En esta actividad partirás de una aplicación Flutter funcional cuyo código está concentrado prácticamente en un único archivo: `main.dart`.

La aplicación permite visualizar un catálogo de productos tecnológicos, consultar diferentes secciones y gestionar una lista de productos favoritos.

Aunque la aplicación funciona correctamente, su organización presenta varios problemas:

- Las diferentes pantallas están construidas dentro de un mismo archivo.
- Existen fragmentos de código repetidos.
- Los datos de los productos están representados mediante estructuras poco organizadas.
- Los estilos visuales están definidos directamente en los widgets.
- No existe una separación clara de responsabilidades.

**Tu misión será refactorizar la aplicación**, reorganizando el código en diferentes archivos y creando las clases necesarias para conseguir una estructura modular, reutilizable y fácil de mantener.

El resultado debe conservar la funcionalidad de la aplicación original.

## 2. Punto de partida

Se proporciona un archivo `main.dart` con toda la aplicación implementada.

Antes de comenzar a modificarlo:

1. Crea un proyecto Flutter nuevo.
2. Sustituye el contenido de `lib/main.dart` por el código proporcionado.
3. Ejecuta la aplicación y comprueba que funciona.
4. Explora sus tres pantallas y prueba la gestión de productos favoritos.

No comiences la refactorización hasta haber comprobado que la aplicación funciona correctamente.

## 3. Desarrollo de la actividad

Debes reorganizar el proyecto creando las clases, archivos y carpetas que consideres necesarios para conseguir la estructura final indicada en este enunciado.

### Tarea 1. Separación de los modelos de datos

Identifica cómo están representados los productos en el código original.

Debes:

- Crear una clase `Product` que represente un producto.
- Definir sus atributos y constructor.
- Sustituir las estructuras de mapas por objetos de esa clase.
- Separar los datos iniciales del catálogo de la lógica de la aplicación.

### Tarea 2. Separación de las pantallas

Identifica las tres interfaces que componen la aplicación y sepáralas en clases independientes.

Cada pantalla debe encargarse exclusivamente de construir su propia interfaz.

Las pantallas podrán recibir datos y funciones mediante parámetros para comunicarse con el componente principal.

### Tarea 3. Creación de widgets reutilizables

Examina las diferentes pantallas e identifica los fragmentos de interfaz que aparecen repetidos.

Debes crear componentes reutilizables mediante clases que extiendan `StatelessWidget`.

Como mínimo, debes identificar y extraer:

- **ProductCard:** tarjeta que representa un producto.
- **SectionTitle:** encabezado de una sección.
- **PrimaryButton:** botón principal de la aplicación.

Cada componente debe poder personalizarse mediante parámetros y constructores, evitando duplicar su implementación.

### Tarea 4. Centralización de los estilos

Los colores, tipografías y dimensiones de la aplicación no deben permanecer dispersos por los diferentes widgets.

Crea archivos específicos para centralizar estos valores:

- Colores de la aplicación.
- Estilos tipográficos.
- Dimensiones, márgenes y radios.

Sustituye los valores literales originales por las constantes correspondientes.

### Tarea 5. Organización del archivo principal

Una vez separadas las responsabilidades, reorganiza `main.dart`.

Este archivo deberá encargarse de:

- Inicializar la aplicación.
- Configurar `MaterialApp` y el tema general.
- Mantener el estado compartido de la aplicación.
- Gestionar los productos favoritos.
- Controlar la navegación entre pantallas.

No debe contener la implementación completa de las diferentes pantallas ni de los componentes reutilizables.

## 4. Estructura final del proyecto

La aplicación deberá quedar organizada siguiendo esta estructura:

```text
lib/
│
├── main.dart
│
├── data/
│   └── sample_products.dart
│
├── models/
│   └── product.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── products_screen.dart
│   └── favorites_screen.dart
│
├── widgets/
│   ├── product_card.dart
│   ├── section_title.dart
│   └── primary_button.dart
│
└── theme/
    ├── app_colors.dart
    ├── app_text_styles.dart
    └── app_dimensions.dart
```

### Responsabilidad de cada archivo

| Archivo | Responsabilidad |
|---|---|
| `main.dart` | Inicialización, configuración, estado compartido y navegación. |
| `data/sample_products.dart` | Catálogo de productos de ejemplo. |
| `models/product.dart` | Clase y estructura de datos de los productos. |
| `screens/home_screen.dart` | Interfaz de la pantalla de inicio. |
| `screens/products_screen.dart` | Interfaz del catálogo completo. |
| `screens/favorites_screen.dart` | Interfaz de productos favoritos. |
| `widgets/product_card.dart` | Componente reutilizable para representar productos. |
| `widgets/section_title.dart` | Encabezados reutilizables de las secciones. |
| `widgets/primary_button.dart` | Botón principal reutilizable. |
| `theme/app_colors.dart` | Colores de la aplicación. |
| `theme/app_text_styles.dart` | Estilos tipográficos. |
| `theme/app_dimensions.dart` | Márgenes, espaciados, radios y dimensiones. |

## 5. Condiciones y requisitos

La refactorización deberá cumplir las siguientes condiciones:

1. La aplicación debe conservar las tres pantallas originales: Inicio, Catálogo y Favoritos.
2. Debe mantenerse la posibilidad de añadir y eliminar productos de favoritos.
3. Los widgets reutilizables deben recibir los datos necesarios mediante parámetros.
4. La gestión del estado compartido debe permanecer en el componente principal.
5. Deben utilizarse imports para comunicar los diferentes archivos.
6. No se permite introducir dependencias externas ni gestores de estado adicionales.
7. La navegación debe seguir siendo sencilla, utilizando una variable de estado y un `switch`. No se utilizarán rutas ni `Navigator`.
8. Se permite modificar y mejorar el código original siempre que se mantenga su funcionalidad.

**Importante:** no se trata de trasladar bloques de código de un archivo a otro sin más. Debes identificar las responsabilidades de cada elemento, decidir qué clases necesitas crear y adaptar sus constructores y parámetros cuando sea necesario.

## 6. Comprobación final

Antes de entregar la actividad, comprueba los siguientes aspectos:

- [ ] El proyecto está organizado siguiendo la estructura indicada.
- [ ] Los productos utilizan la clase `Product`.
- [ ] Las tres pantallas están separadas en sus respectivos archivos.
- [ ] Los widgets repetidos se han convertido en componentes reutilizables.
- [ ] Los colores, estilos y dimensiones están centralizados.
- [ ] `main.dart` conserva la gestión del estado y la navegación.
- [ ] La aplicación se ejecuta sin errores.
- [ ] Es posible cambiar entre las tres pantallas.
- [ ] Es posible añadir y eliminar productos favoritos.
- [ ] Los cambios realizados en favoritos se reflejan correctamente en las diferentes pantallas.

## 7. Distribución orientativa del tiempo

| Tiempo | Trabajo |
|---|---|
| 5 minutos | Ejecutar la aplicación y analizar el código. |
| 8 minutos | Crear el modelo `Product` y separar los datos. |
| 13 minutos | Extraer las tres pantallas. |
| 12 minutos | Crear los widgets reutilizables. |
| 7 minutos | Centralizar los estilos y dimensiones. |
| 5 minutos | Comprobar el funcionamiento y la estructura final. |

**Resultado esperado:** una aplicación Flutter funcional, organizada en diferentes archivos y con una clara separación de responsabilidades, que permita reutilizar componentes y mantener el código de forma sencilla.
