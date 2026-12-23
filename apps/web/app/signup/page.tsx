import Link from "next/link";
import { supabaseConfigured } from "@/lib/env";
import { SignupForm } from "./SignupForm";

export const metadata = { title: "Create an account", robots: { index: false } };

export default function Signup() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-slate-50 p-6">
      <div className="w-full max-w-md rounded-2xl bg-white p-8 shadow-sm">
        <Link href="/" className="text-sm text-brand-dark">← Back to Kornfield Printing</Link>
        <h1 className="mt-4 text-2xl font-bold">Create your account</h1>
        <p className="mt-1 text-sm text-slate-600">Track orders, approve proofs and reorder in a few clicks.</p>
        <div className="mt-6">
          {supabaseConfigured ? <SignupForm /> : (
            <p className="rounded-md bg-gold-light p-4 text-sm">Accounts aren't set up on this deployment yet. Add <code>NEXT_PUBLIC_SUPABASE_URL</code> and <code>NEXT_PUBLIC_SUPABASE_ANON_KEY</code> to the environment.</p>
          )}
        </div>
        <p className="mt-6 text-center text-sm">Already have an account? <Link href="/login" className="font-semibold text-brand-dark">Sign in</Link></p>
      </div>
    </div>
  );
}
