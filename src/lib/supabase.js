import { createClient } from '@supabase/supabase-js';

// The publishable key is designed for browser use; database access is still
// protected by Supabase Auth and Row Level Security policies.
const url = import.meta.env.VITE_SUPABASE_URL || 'https://qlzwvlxsrjjfrpesmdoo.supabase.co';
const key = import.meta.env.VITE_SUPABASE_ANON_KEY || 'sb_publishable_EAtb6BIs6YAPfBHgw8JLxA_T15JMYny';

export const isSupabaseConfigured = Boolean(url && key);
export const supabase = createClient(url, key);
