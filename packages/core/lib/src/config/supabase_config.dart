class SupabaseConfig {
  static const url = 'https://zmlxactotfpbzhihohmc.supabase.co';
  static const publishableKey = 'sb_secret_IHj6wqeI95bgczrZey5LvA_Cly7I2hO';
  
 
  static void ensureConfigured() {
    assert(url.isNotEmpty && publishableKey.isNotEmpty,
        'Run with --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...');
  }
}