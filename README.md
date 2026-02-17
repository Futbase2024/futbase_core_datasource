# FutBase Core Datasource

Core datasource infrastructure for FutBase applications with Supabase backend.

## Features

- Complete CRUD operations for all entities
- Real-time data streaming with Supabase
- Factory pattern for easy datasource creation
- Comprehensive error handling
- Type-safe entities with Equatable

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  futbase_core_datasource:
    path: ../futbase_core_datasource
```

Or via git:

```yaml
dependencies:
  futbase_core_datasource:
    git:
      url: https://github.com/Futbase2024/futbase_core_datasource.git
      ref: main
```

## Usage

### Initialize Supabase

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://your-project.supabase.co',
    anonKey: 'your-anon-key',
  );
  runApp(MyApp());
}
```

### Using Datasources

```dart
import 'package:futbase_core_datasource/futbase_core_datasource.dart';

// Create datasource instances using factories
final clubesDS = ClubesDataSourceFactory.createSupabase();
final equiposDS = EquiposDataSourceFactory.createSupabase();
final usuariosDS = UsuariosDataSourceFactory.createSupabase();
final categoriasDS = CategoriasDataSourceFactory.createSupabase();

// Get all clubes
final clubes = await clubesDS.getAll();
for (final club in clubes) {
  print('${club.club} - ${club.codigo}');
}

// Get equipos by club
final equipos = await equiposDS.getByClub(1);

// Authenticate user
final usuario = await usuariosDS.authenticate('user@example.com', 'password');
if (usuario != null) {
  print('Welcome ${usuario.nombreCompleto}');
}

// Watch real-time changes
clubesDS.watchAll().listen((clubes) {
  print('Clubes updated: ${clubes.length}');
});
```

## Available Datasources

| Datasource | Table | Description |
|------------|-------|-------------|
| CategoriasDataSource | tcategorias | Age categories |
| ClubesDataSource | tclubes | Football clubs |
| EquiposDataSource | tequipos | Teams |
| UsuariosDataSource | tusuarios | Users |

## Error Handling

```dart
try {
  final club = await clubesDS.getById('999');
} on EntityNotFoundException catch (e) {
  print('Club not found: ${e.entityId}');
} on DatasourceException catch (e) {
  print('Error: ${e.message}');
}
```

## License

MIT
