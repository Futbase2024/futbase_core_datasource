import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/typedefs/typedefs.dart';
import 'clubes_contract.dart';
import 'implementations/supabase/clubes_supabase_impl.dart';

/// Factory class for creating [ClubesDataSource] instances
class ClubesDataSourceFactory {
  static ClubesDataSource createSupabase({SupabaseClient? client}) {
    return SupabaseClubesDataSource(client: client);
  }
}
