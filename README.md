# Cat Breeds App - Pragma Technical Test

Una aplicación Flutter que muestra información sobre razas de gatos utilizando The Cat API.

## Arquitectura

Este proyecto implementa **Clean Architecture** con las siguientes capas:

```
lib/
├── core/                    # Utilidades y configuraciones globales
│   ├── constants/
│   ├── error/
│   ├── network/
│   └── usecases/
├── features/
│   └── cat_breeds/
│       ├── data/            # Capa de datos
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/          # Capa de dominio (entidades y casos de uso)
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/    # Capa de presentación (UI y BLoC)
│           ├── bloc/
│           ├── pages/
│           └── widgets/
└── injection_container.dart # Configuración de dependencias
```

## Principios Aplicados

### SOLID

- **Single Responsibility**: Cada clase tiene una única responsabilidad
- **Open/Closed**: Extensible sin modificar código existente
- **Liskov Substitution**: Uso de abstracciones e interfaces
- **Interface Segregation**: Interfaces específicas por funcionalidad
- **Dependency Inversion**: Dependencias invertidas mediante abstracciones

### Patrones de Diseño

- **Repository Pattern**: Abstracción de la capa de datos
- **BLoC Pattern**: Gestión de estado predictible
- **Dependency Injection**: Inyección de dependencias con GetIt
- **Factory Pattern**: Creación de modelos desde JSON
- **Either Pattern**: Manejo de errores funcional

## Características

- ✅ Pantalla de splash con logo
- ✅ Listado de razas con imágenes
- ✅ Búsqueda por nombre de raza
- ✅ Detalle completo de cada raza
- ✅ Scroll infinito en detalle
- ✅ Manejo de errores
- ✅ Caché de imágenes
- ✅ Arquitectura escalable y mantenible

## Configuración

### API Key

La API key está configurada en: `lib/core/constants/api_constants.dart`

```dart
static const String apiKey = 'live_99Qe4Ppj34NdplyLW67xCV7Ds0oSLKGgcWWYnSzMJY9C0QOu0HUR4azYxWkyW2nr';
```

## Instalación

```bash
# Instalar dependencias
flutter pub get

# Ejecutar la aplicación
flutter run

# Ejecutar tests
flutter test
```

## Requisitos

- Flutter 3.0.0 o superior
- Dart 3.0.0 o superior

## Dependencias Principales

- **flutter_bloc**: Gestión de estado
- **dio**: Cliente HTTP
- **get_it**: Inyección de dependencias
- **equatable**: Comparación de objetos
- **cached_network_image**: Caché de imágenes

## Autor

German Elard Ruelas Castillo

## Licencia

Este proyecto es parte de una prueba técnica para Pragma.
