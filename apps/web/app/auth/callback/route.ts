import { NextResponse, type NextRequest } from "next/server";
import { homePath } from "@kornfield/shared";
import { supabaseServer } from "@/lib/supabase/server";
import { getSessionUser } from "@/lib/auth";

/** Landing point for email sign-in links. */
export async function GET(request: NextRequest) {
  const { searchParams, origin } = request.nextUrl;
  const code = searchParams.get("code");
  const next = searchParams.get("next") ?? "";
  if (code) {
    const supabase = await supabaseServer();
    const { error } = await supabase.auth.exchangeCodeForSession(code);
    if (!error) {
      const user = await getSessionUser();
      const dest = next.startsWith("/") && !next.startsWith("//") ? next : homePath(user?.role ?? "customer");
      return NextResponse.redirect(`${origin}${dest}`);
    }
  }
  return NextResponse.redirect(`${origin}/login?error=link`);
}
