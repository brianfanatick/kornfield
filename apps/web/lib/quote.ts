export interface QuoteRequest {
  project: string;
  name: string;
  email: string;
  phone: string;
  product: string;
  quantity: string;
  deadline: string;
  delivery: "pickup" | "ship";
  details: string;
}

export type QuoteResult = { ok: true } | { ok: false; errors: Partial<Record<keyof QuoteRequest, string>>; values: Record<string, string> };

export function validateQuote(input: Record<string, unknown>): { data?: QuoteRequest; errors: Partial<Record<keyof QuoteRequest, string>> } {
  const s = (k: string) => String(input[k] ?? "").trim();
  const data: QuoteRequest = {
    project: s("project"), name: s("name"), email: s("email"), phone: s("phone"), product: s("product"),
    quantity: s("quantity"), deadline: s("deadline"), delivery: s("delivery") === "ship" ? "ship" : "pickup", details: s("details"),
  };
  const errors: Partial<Record<keyof QuoteRequest, string>> = {};
  if (data.name.length < 2) errors.name = "Please enter your name.";
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(data.email)) errors.email = "Please enter a valid email.";
  if (data.phone.replace(/\D/g, "").length < 10) errors.phone = "Please enter a phone number.";
  if (!data.product) errors.product = "Tell us what you would like printed.";
  if (data.details.length < 10) errors.details = "Add a few details (size, colors, material).";
  return Object.keys(errors).length ? { errors } : { data, errors };
}
