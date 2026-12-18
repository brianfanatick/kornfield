/** Supabase is optional in local dev: without these, the public site still works and sign-in shows a setup notice. */
export const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL ?? "";
export const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ?? "";
export const supabaseConfigured = !!(supabaseUrl && supabaseAnonKey);
