class SupabaseConfig {
  static const url = 'https://zmlxactotfpbzhihohmc.supabase.co';
  static const publishableKey = 'sb_publishable_cpZORsIXfXBr1o0EniC-8A_7hy4s6Ac';
  
 
  static void ensureConfigured() {
    assert(url.isNotEmpty && publishableKey.isNotEmpty,
        'Run with --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...');
  }
}