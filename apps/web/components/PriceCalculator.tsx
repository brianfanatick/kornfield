"use client";

import { useMemo, useState } from "react";
import { addonTotalCents, areaTotalCents, finishingCents, formatCents, printTotalCents } from "@kornfield/shared";
import type { Pricing } from "@/lib/catalog";

/**
 * Live price for every pricing model carried over from kornfieldonline.com:
 * simple, variations, wp2print quantity tables (+ finishing), area (banners)
 * and sign/banner option forms. Checkout plugs in where "Order" links today.
 */
export function PriceCalculator({ name, pricing, basePriceCents }: { name: string; pricing: Pricing; basePriceCents: number | null }) {
  const initial = useMemo(() => {
    const o: Record<string, string> = {};
    if (pricing.kind === "print" || pricing.kind === "area") {
      for (const [k, v] of Object.entries(pricing.options)) o[k] = v[0];
      for (const [k, v] of Object.entries(pricing.finishing)) o[k] = v[0];
    }
    if (pricing.kind === "variable") for (const a of pricing.attributes) o[a.name] = a.values[0];
    if (pricing.kind === "addons") for (const f of pricing.fields) if (f.required) o[f.field] = f.options[0]?.value ?? "";
    return o;
  }, [pricing]);
  const [chosen, setChosen] = useState<Record<string, string>>(initial);
  const [qty, setQty] = useState(pricing.kind === "print" ? pricing.quantities[0] : 1);
  const [size, setSize] = useState({ w: 36, h: 72 });
  const set = (k: string, v: string) => setChosen((c) => ({ ...c, [k]: v }));

  let total: number | null = null;
  let note = "";
  switch (pricing.kind) {
    case "simple":
      total = basePriceCents != null ? basePriceCents * qty : null;
      break;
    case "variable": {
      const v = pricing.variations.find((x) => Object.entries(x.options).every(([k, val]) => chosen[k] === val));
      const unit = v?.priceCents ?? basePriceCents;
      total = unit != null ? unit * qty : null;
      break;
    }
    case "print": {
      const base = printTotalCents(pricing.rows, chosen, qty);
      const fin = finishingCents(pricing.finishingRows, chosen, Object.keys(pricing.finishing), qty);
      total = base != null && fin != null ? base + fin : null;
      if (base == null) note = "This combination is priced on request.";
      break;
    }
    case "area": {
      const each = areaTotalCents(pricing.breaks, size.w, size.h);
      const fin = finishingCents(pricing.finishingRows, chosen, Object.keys(pricing.finishing), 1) ?? 0;
      total = each != null ? (each + fin) * qty : null;
      break;
    }
    case "addons": {
      const add = addonTotalCents(pricing.fields, chosen);
      const unit = (basePriceCents ?? 0) + add;
      total = unit > 0 ? unit * qty : null;
      break;
    }
  }

  const summary = [
    `${qty} x ${name}`,
    pricing.kind === "area" ? `${size.w} x ${size.h} in` : "",
    ...Object.entries(chosen).filter(([, v]) => v).map(([k, v]) => `${k}: ${v}`),
  ].filter(Boolean).join(", ");

  const Select = ({ label, values, value, onChange, priceOf }: { label: string; values: string[]; value: string; onChange: (v: string) => void; priceOf?: (v: string) => number | null }) => (
    <label className="block text-sm font-semibold">
      {label}
      <select value={value} onChange={(e) => onChange(e.target.value)} className="field font-normal">
        {values.map((v) => {
          const p = priceOf?.(v);
          return <option key={v} value={v}>{v}{p ? ` (+${formatCents(p)})` : ""}</option>;
        })}
      </select>
    </label>
  );

  return (
    <div className="mt-6 space-y-4 rounded-xl border border-slate-200 p-5">
      {(pricing.kind === "print" || pricing.kind === "area") && (
        <div className="grid gap-4 sm:grid-cols-2">
          {Object.entries(pricing.options).filter(([, v]) => v.length > 0).map(([k, v]) => <Select key={k} label={k} values={v} value={chosen[k]} onChange={(x) => set(k, x)} />)}
          {Object.entries(pricing.finishing).map(([k, v]) => <Select key={k} label={k} values={v} value={chosen[k]} onChange={(x) => set(k, x)} />)}
        </div>
      )}
      {pricing.kind === "area" && (
        <div className="grid grid-cols-2 gap-4">
          <label className="block text-sm font-semibold">Width (inches)<input type="number" min={6} value={size.w} onChange={(e) => setSize((s) => ({ ...s, w: Number(e.target.value) || 0 }))} className="field font-normal" /></label>
          <label className="block text-sm font-semibold">Height (inches)<input type="number" min={6} value={size.h} onChange={(e) => setSize((s) => ({ ...s, h: Number(e.target.value) || 0 }))} className="field font-normal" /></label>
        </div>
      )}
      {pricing.kind === "variable" && (
        <div className="grid gap-4 sm:grid-cols-2">
          {pricing.attributes.map((a) => a.values.every((v) => v.trim().startsWith("#")) ? (
            <fieldset key={a.name}>
              <legend className="mb-2 text-sm font-semibold">{a.name.replace(/^Select /, "")}</legend>
              <div className="flex flex-wrap gap-2">
                {a.values.map((v) => (
                  <button key={v} type="button" aria-label={v} onClick={() => set(a.name, v)} style={{ background: v.replace(/\s/g, "") }}
                    className={`h-8 w-8 rounded-full border-2 ${chosen[a.name] === v ? "border-ink ring-2 ring-brand" : "border-white shadow"}`} />
                ))}
              </div>
            </fieldset>
          ) : <Select key={a.name} label={a.name.replace(/^Select /, "")} values={a.values} value={chosen[a.name]} onChange={(x) => set(a.name, x)} />)}
        </div>
      )}
      {pricing.kind === "addons" && (
        <div className="grid gap-4 sm:grid-cols-2">
          {pricing.fields.map((f) => (
            <Select key={f.field} label={f.field + (f.required ? "" : " (optional)")} values={[...(f.required ? [] : [""]), ...f.options.map((o) => o.value)]}
              value={chosen[f.field] ?? ""} onChange={(x) => set(f.field, x)} priceOf={(v) => f.options.find((o) => o.value === v)?.priceCents ?? null} />
          ))}
        </div>
      )}
      <label className="block text-sm font-semibold">
        Quantity
        {pricing.kind === "print" ? (
          <select value={qty} onChange={(e) => setQty(Number(e.target.value))} className="field w-40 font-normal">
            {pricing.quantities.map((q) => <option key={q} value={q}>{q.toLocaleString()}</option>)}
          </select>
        ) : (
          <input type="number" min={1} value={qty} onChange={(e) => setQty(Math.max(1, Number(e.target.value) || 1))} className="field w-32 font-normal" />
        )}
      </label>
      <div className="flex flex-wrap items-end justify-between gap-3 border-t border-slate-200 pt-4">
        <div>
          <p className="text-3xl font-bold text-brand-dark">{total != null ? formatCents(total) : "Price on request"}</p>
          {total != null && qty > 1 && <p className="text-sm text-slate-500">{formatCents(Math.round(total / qty))} each</p>}
          {note && <p className="text-sm text-amber-700">{note}</p>}
        </div>
        <a href={`/request-print-quote?product=${encodeURIComponent(summary)}`} className="btn-primary">{total != null ? "Order this" : "Request a price"}</a>
      </div>
      <p className="text-xs text-slate-500">You approve a proof before anything is printed. Online checkout is coming next; for now we confirm your order by email or phone.</p>
    </div>
  );
}
