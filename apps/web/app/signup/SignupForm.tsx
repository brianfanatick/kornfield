"use client";

import { useActionState } from "react";
import { signUp, type SignupState } from "./actions";

export function SignupForm() {
  const [state, action, pending] = useActionState<SignupState, FormData>(signUp, null);
  if (state?.sent) {
    return (
      <div className="rounded-md bg-green-50 p-4 text-sm text-green-900">
        <p className="font-semibold">Check your email</p>
        <p className="mt-1">We sent a confirmation link to {state.sent}. Open it to finish setting up your account.</p>
      </div>
    );
  }
  return (
    <form action={action} className="space-y-3">
      <label className="block text-sm font-semibold">Full name<input name="full_name" required autoComplete="name" className="field font-normal" /></label>
      <label className="block text-sm font-semibold">Email<input name="email" type="email" required autoComplete="email" className="field font-normal" /></label>
      <label className="block text-sm font-semibold">Password<input name="password" type="password" required minLength={10} autoComplete="new-password" className="field font-normal" />
        <span className="mt-1 block text-xs font-normal text-slate-500">At least 10 characters.</span></label>
      <div className="grid gap-3 sm:grid-cols-2">
        <label className="block text-sm font-semibold">Company or school <span className="font-normal text-slate-500">(optional)</span><input name="company" autoComplete="organization" className="field font-normal" /></label>
        <label className="block text-sm font-semibold">Phone <span className="font-normal text-slate-500">(optional)</span><input name="phone" type="tel" autoComplete="tel" className="field font-normal" /></label>
      </div>
      {state?.error && <p className="text-sm text-red-600">{state.error}</p>}
      <button disabled={pending} className="btn-primary w-full">{pending ? "Creating account..." : "Create account"}</button>
      <p className="text-xs text-slate-500">Ordering for a company with a Kornfield store? Sign up with your work email and you'll see your store after confirming.</p>
    </form>
  );
}
