/// FutBase Core Datasource
///
/// A comprehensive datasource package for FutBase applications
/// with Supabase backend integration.
///
/// ## Usage
///
/// ```dart
/// import 'package:futbase_core_datasource/futbase_core_datasource.dart';
///
/// // Create datasource instances using factories
/// final clubesDS = ClubesDataSourceFactory.createSupabase();
/// final equiposDS = EquiposDataSourceFactory.createSupabase();
/// final usuariosDS = UsuariosDataSourceFactory.createSupabase();
///
/// // Use the datasources
/// final clubes = await clubesDS.getAll();
/// final equipos = await equiposDS.getByClub(1);
/// final usuario = await usuariosDS.getByEmail('user@example.com');
/// ```
library futbase_core_datasource;

// Core exports
export 'src/core/core.dart';

// Utils exports
export 'src/utils/utils.dart';

// Datasources exports
export 'src/datasources/datasources.dart';
