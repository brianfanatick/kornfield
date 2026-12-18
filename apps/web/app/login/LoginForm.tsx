"use client";

import { useActionState } from "react";
import { sendMagicLink, signInWithPassword, type LoginState } from "./actions";

export function LoginForm({ next }: { next?: string }) {
  const [pwState, pwAction, pwPending] = useActionState<LoginState, FormData>(signInWithPassword, null);
  const [mlState, mlAction, mlPending] = useActionState<LoginState, FormData>(sendMagicLink, null);
  return (
    <div className="space-y-8">
      <form action={pwAction} className="space-y-3">
        <input type="hidden" name="next" value={next ?? ""} />
        <label className="block text-sm font-semibold">Email<input name="email" type="email" required autoComplete="email" className="field font-normal" /></label>
        <label className="block text-sm font-semibold">Password<input name="password" type="password" required autoComplete="current-password" className="field font-normal" /></label>
        {pwState?.error && <p className="text-sm text-red-600">{pwState.error}</p>}
        <button disabled={pwPending} className="btn-primary w-full">{pwPending ? "Signing in..." : "Sign in"}</button>
      </form>
      <div className="border-t border-slate-200 pt-6">
        <p className="mb-2 text-sm font-semibold">Or get a sign-in link by email</p>
        {mlState?.sent ? (
          <p className="rounded-md bg-green-50 p-3 text-sm text-green-800">Check your email for a sign-in link.</p>
        ) : (
          <form action={mlAction} className="flex gap-2">
            <input type="hidden" name="next" value={next ?? ""} />
            <input name="email" type="email" required placeholder="you@example.com" className="field mt-0" />
            <button disabled={mlPending} className="btn-ghost whitespace-nowrap">Send link</button>
          </form>
        )}
        {mlState?.error && <p className="mt-2 text-sm text-red-600">{mlState.error}</p>}
      </div>
    </div>
  );
}
