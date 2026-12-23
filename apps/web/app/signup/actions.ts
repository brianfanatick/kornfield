"use server";

import { headers } from "next/headers";
import { supabaseServer } from "@/lib/supabase/server";

export type SignupState = { error?: string; sent?: string } | null;

const str = (f: FormData, k: string) => String(f.get(k) ?? "").trim();

export async function signUp(_: SignupState, form: FormData): Promise<SignupState> {
  const email = str(form, "email").toLowerCase();
  const password = String(form.get("password") ?? "");
  const fullName = str(form, "full_name");
  if (!fullName) return { error: "Enter your name." };
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return { error: "Enter a valid email address." };
  if (password.length < 10) return { error: "Use a password of at least 10 characters." };
  const supabase = await supabaseServer();
  const origin = (await headers()).get("origin") ?? "";
  const { error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      // The database turns these into the profile and account (see the accounts_client_stores migration).
      data: { full_name: fullName.slice(0, 120), company: str(form, "company").slice(0, 120), phone: str(form, "phone").slice(0, 30) },
      emailRedirectTo: `${origin}/auth/callback`,
    },
  });
  // Same answer whether or not the email is already registered, so the form can't be used to look up accounts.
  if (error && !/registered|exists/i.test(error.message)) return { error: "We couldn't create the account. Try again in a minute." };
  return { sent: email };
}
