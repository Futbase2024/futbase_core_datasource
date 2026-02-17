import 'package:supabase_flutter/supabase_flutter.dart';

import 'equipos_contract.dart';
import 'implementations/supabase/equipos_supabase_impl.dart';

class EquiposDataSourceFactory {
  static EquiposDataSource createSupabase({SupabaseClient? client}) {
    return SupabaseEquiposDataSource(client: client);
  }
}
