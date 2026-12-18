"use client";

import { useActionState } from "react";
import { submitQuote } from "./actions";
import type { QuoteResult } from "@/lib/quote";

export function QuoteForm({ product = "" }: { product?: string }) {
  const [state, action, pending] = useActionState<QuoteResult | null, FormData>(submitQuote, null);
  if (state?.ok) {
    return <div className="rounded-lg bg-green-50 p-6 text-green-900"><p className="text-lg font-semibold">Thanks, we got your request.</p><p className="mt-1">We will reply with a price, usually within one business day.</p></div>;
  }
  const err = (k: string) => (state && !state.ok ? (state.errors as Record<string, string>)[k] : undefined);
  const val = (k: string) => (state && !state.ok ? state.values[k] : undefined);
  const F = (p: { name: string; label: string; type?: string; required?: boolean; def?: string }) => (
    <Field {...p} def={val(p.name) ?? p.def} error={err(p.name)} />
  );
  return (
    <form action={action} className="grid gap-5 sm:grid-cols-2">
      <input type="text" name="company_website" tabIndex={-1} autoComplete="off" className="hidden" aria-hidden />
      <div className="sm:col-span-2"><F name="product" label="What would you like printed?" required def={product} /></div>
      <F name="name" label="Your name" required />
      <F name="email" label="Email" type="email" required />
      <F name="phone" label="Phone" type="tel" required />
      <F name="project" label="Project or company name" />
      <F name="quantity" label="Quantity" />
      <F name="deadline" label="Needed by" type="date" />
      <fieldset className="text-sm font-semibold sm:col-span-2">
        <legend>Delivery</legend>
        <label className="mr-6 font-normal"><input type="radio" name="delivery" value="pickup" defaultChecked /> Pick up in Atlanta</label>
        <label className="font-normal"><input type="radio" name="delivery" value="ship" /> Ship to me</label>
      </fieldset>
      <label className="block text-sm font-semibold sm:col-span-2">
        Details<span className="text-red-600"> *</span>
        <textarea name="details" defaultValue={val("details")} rows={5} required className="field font-normal" placeholder="Size, paper or material, colors, sides, finishing, engraving text..." />
        {err("details") && <span className="mt-1 block font-normal text-red-600">{err("details")}</span>}
      </label>
      <div className="sm:col-span-2">
        <button type="submit" disabled={pending} className="btn-primary disabled:opacity-60">{pending ? "Sending..." : "Send quote request"}</button>
      </div>
    </form>
  );
}

function Field({ name, label, type = "text", required = false, def = "", error }: { name: string; label: string; type?: string; required?: boolean; def?: string; error?: string }) {
  return (
    <label className="block text-sm font-semibold">
      {label}{required && <span className="text-red-600"> *</span>}
      <input name={name} type={type} defaultValue={def} required={required} className="field font-normal" />
      {error && <span className="mt-1 block font-normal text-red-600">{error}</span>}
    </label>
  );
}
