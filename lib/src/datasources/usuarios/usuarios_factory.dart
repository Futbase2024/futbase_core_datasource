import 'package:supabase_flutter/supabase_flutter.dart';

import 'usuarios_contract.dart';
import 'implementations/supabase/usuarios_supabase_impl.dart';

class UsuariosDataSourceFactory {
  static UsuariosDataSource createSupabase({SupabaseClient? client}) {
    return SupabaseUsuariosDataSource(client: client);
  }
}
