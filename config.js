/* Public values only: the anon key is safe to publish because row-level security
   (supabase/schema.sql) only lets visitors INSERT; only the admin account can read. */
window.SURVEY_CONFIG = {
  supabaseUrl: 'https://YOUR-PROJECT-REF.supabase.co',
  supabaseAnonKey: 'YOUR-ANON-PUBLIC-KEY'
};
