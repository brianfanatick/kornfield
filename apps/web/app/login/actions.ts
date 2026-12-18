"use server";

import { headers } from "next/headers";
import { redirect } from "next/navigation";
import { homePath } from "@kornfield/shared";
import { supabaseServer } from "@/lib/supabase/server";
import { getSessionUser } from "@/lib/auth";

export type LoginState = { error?: string; sent?: boolean } | null;

const safeNext = (v: FormDataEntryValue | null) => {
  const s = String(v ?? "");
  return s.startsWith("/") && !s.startsWith("//") ? s : "";
};

export async function signInWithPassword(_: LoginState, form: FormData): Promise<LoginState> {
  const supabase = await supabaseServer();
  const { error } = await supabase.auth.signInWithPassword({ email: String(form.get("email")), password: String(form.get("password")) });
  if (error) return { error: "That email and password don't match." };
  const user = await getSessionUser();
  redirect(safeNext(form.get("next")) || homePath(user!.role));
}

export async function sendMagicLink(_: LoginState, form: FormData): Promise<LoginState> {
  const supabase = await supabaseServer();
  const origin = (await headers()).get("origin") ?? "";
  const next = safeNext(form.get("next"));
  const { error } = await supabase.auth.signInWithOtp({
    email: String(form.get("email")),
    options: { emailRedirectTo: `${origin}/auth/callback${next ? `?next=${encodeURIComponent(next)}` : ""}` },
  });
  return error ? { error: "We couldn't send the link. Check the email address." } : { sent: true };
}
