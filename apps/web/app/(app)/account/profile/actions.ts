"use server";

import { revalidatePath } from "next/cache";
import { getSessionUser } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";

export type ProfileState = { error?: string; saved?: boolean } | null;

export async function saveProfile(_: ProfileState, form: FormData): Promise<ProfileState> {
  const user = await getSessionUser();
  if (!user) return { error: "Sign in again." };
  const fullName = String(form.get("full_name") ?? "").trim().slice(0, 120);
  if (!fullName) return { error: "Enter your name." };
  const supabase = await supabaseServer();
  // Row-level security only lets people change their own name, never their role or account.
  const { error } = await supabase.from("profiles").update({ full_name: fullName }).eq("id", user.id);
  if (error) return { error: "Couldn't save. Try again." };
  if (user.role === "customer" && user.accountId) {
    const phone = String(form.get("phone") ?? "").trim().slice(0, 30) || null;
    const sms = form.get("sms_opt_in") === "on";
    await supabase.from("accounts").update({ phone, sms_opt_in: sms }).eq("id", user.accountId);
  }
  revalidatePath("/account", "layout");
  return { saved: true };
}
