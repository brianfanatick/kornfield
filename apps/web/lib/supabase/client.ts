"use client";

import { createBrowserClient } from "@supabase/ssr";
import { supabaseAnonKey, supabaseUrl } from "@/lib/env";

export const supabaseBrowser = () => createBrowserClient(supabaseUrl, supabaseAnonKey);
