"use server";

import { validateQuote, type QuoteResult } from "@/lib/quote";

export async function submitQuote(_prev: QuoteResult | null, form: FormData): Promise<QuoteResult> {
  // Honeypot: real people never fill this hidden field.
  if (form.get("company_website")) return { ok: true };
  const raw = Object.fromEntries([...form.entries()].map(([k, v]) => [k, String(v)]));
  const { data, errors } = validateQuote(raw);
  if (!data) return { ok: false, errors, values: raw };
  // TODO(launch): send to QUOTE_INBOX with an email provider (Resend, Postmark or SES)
  // and store it in the orders database once the backend exists.
  console.info("[quote-request]", JSON.stringify(data));
  return { ok: true };
}
