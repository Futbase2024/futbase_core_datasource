import 'package:supabase_flutter/supabase_flutter.dart';

import '../../utils/typedefs/typedefs.dart';
import 'categorias_contract.dart';
import 'implementations/supabase/categorias_supabase_impl.dart';

/// Enumeration of available datasource types
enum CategoriasDataSourceType {
  supabase,
  mock,
}

/// Factory class for creating [CategoriasDataSource] instances
class CategoriasDataSourceFactory {
  /// Creates a [CategoriasDataSource] instance based on the specified type
  static CategoriasDataSource create({
    CategoriasDataSourceType type = CategoriasDataSourceType.supabase,
    DataSourceConfig? config,
  }) {
    switch (type) {
      case CategoriasDataSourceType.supabase:
        return _createSupabaseDataSource(config);
      case CategoriasDataSourceType.mock:
        return _createMockDataSource(config);
    }
  }

  /// Creates a Supabase datasource instance
  static SupabaseCategoriasDataSource _createSupabaseDataSource(
    DataSourceConfig? config,
  ) {
    final client = config?['supabase_client'] as SupabaseClient?;
    return SupabaseCategoriasDataSource(client: client);
  }

  /// Creates a mock datasource instance for testing
  static CategoriasDataSource _createMockDataSource(
    DataSourceConfig? config,
  ) {
    // For now, return Supabase datasource as mock
    // In a real implementation, you would create a MockCategoriasDataSource
    return _createSupabaseDataSource(config);
  }

  /// Creates a Supabase datasource with default configuration
  static CategoriasDataSource createSupabase({
    SupabaseClient? client,
  }) {
    return create(
      type: CategoriasDataSourceType.supabase,
      config: {'supabase_client': client},
    );
  }
}
