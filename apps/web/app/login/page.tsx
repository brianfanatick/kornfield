import Link from "next/link";
import { supabaseConfigured } from "@/lib/env";
import { LoginForm } from "./LoginForm";

export const metadata = { title: "Sign in", robots: { index: false } };

export default async function Login({ searchParams }: { searchParams: Promise<{ next?: string; denied?: string; error?: string }> }) {
  const { next, denied, error } = await searchParams;
  return (
    <div className="flex min-h-screen items-center justify-center bg-slate-50 p-6">
      <div className="w-full max-w-md rounded-2xl bg-white p-8 shadow-sm">
        <Link href="/" className="text-sm text-brand-dark">← Back to Kornfield Printing</Link>
        <h1 className="mt-4 text-2xl font-bold">Sign in</h1>
        {denied && <p className="mt-4 rounded-md bg-red-50 p-3 text-sm text-red-700">Your account doesn't have access to that page.</p>}
        {error && <p className="mt-4 rounded-md bg-red-50 p-3 text-sm text-red-700">That sign-in link expired. Request a new one.</p>}
        <div className="mt-6">
          {supabaseConfigured ? <LoginForm next={next} /> : (
            <p className="rounded-md bg-gold-light p-4 text-sm">Sign-in isn't set up on this deployment yet. Add <code>NEXT_PUBLIC_SUPABASE_URL</code> and <code>NEXT_PUBLIC_SUPABASE_ANON_KEY</code> to the environment.</p>
          )}
        </div>
        <p className="mt-6 text-center text-sm">New here? <Link href="/signup" className="font-semibold text-brand-dark">Create an account</Link></p>
      </div>
    </div>
  );
}
