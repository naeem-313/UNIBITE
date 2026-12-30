import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';

class SupabaseBootstrap {
  SupabaseBootstrap._();

  static bool _ready = false;
  static bool get isReady => _ready;

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    if (!SupabaseConfig.isConfigured) return;

    // Verify the configured Supabase project is reachable before enabling the
    // auth gate. If the project was paused/deleted (e.g. NXDOMAIN) or offline,
    // gracefully fall back to local demo mode so the user is never locked out.
    try {
      final res = await http
          .get(
            Uri.parse('${SupabaseConfig.url}/auth/v1/settings'),
            headers: {'apikey': SupabaseConfig.anonKey},
          )
          .timeout(const Duration(seconds: 4));
      if (res.statusCode >= 500) {
        debugPrint(
          'Supabase unreachable (HTTP ${res.statusCode}); running in demo mode.',
        );
        return;
      }
    } catch (e) {
      debugPrint('Supabase unreachable ($e); running in demo mode.');
      return;
    }

    try {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        anonKey: SupabaseConfig.anonKey,
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
        ),
      );
      _ready = true;
    } catch (e) {
      debugPrint('Supabase init failed ($e); running in demo mode.');
      _ready = false;
    }
  }
}
