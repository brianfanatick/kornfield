import { redirect } from "next/navigation";
import { can, type Permission, type Role } from "@kornfield/shared";
import { supabaseConfigured } from "@/lib/env";
import { supabaseServer } from "@/lib/supabase/server";

export interface SessionUser {
  id: string;
  email: string;
  fullName: string;
  role: Role;
  accountId: string | null;
  vendorId: string | null;
  /** Client store of the user's account, for members of premium clients such as PFCU. */
  store: { slug: string; name: string } | null;
}

/** The signed-in user with their profile (role), or null. */
export async function getSessionUser(): Promise<SessionUser | null> {
  if (!supabaseConfigured) return null;
  const supabase = await supabaseServer();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return null;
  const { data: profile } = await supabase
    .from("profiles")
    .select("full_name, role, account_id, vendor_id")
    .eq("id", user.id)
    .single();
  let store: SessionUser["store"] = null;
  if (profile?.account_id) {
    const { data } = await supabase.from("client_stores").select("slug, name").eq("account_id", profile.account_id).eq("active", true).maybeSingle();
    store = data ?? null;
  }
  return {
    id: user.id,
    email: user.email ?? "",
    fullName: profile?.full_name ?? user.email ?? "",
    role: (profile?.role as Role) ?? "customer",
    accountId: profile?.account_id ?? null,
    vendorId: profile?.vendor_id ?? null,
    store,
  };
}

/** Use at the top of protected pages. Row-level security still applies to every query. */
export async function requirePermission(permission: Permission, from: string) {
  const user = await getSessionUser();
  if (!user) redirect(`/login?next=${encodeURIComponent(from)}`);
  if (!can(user.role, permission)) redirect("/login?denied=1");
  return user;
}
