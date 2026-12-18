"use client";

import { useMemo, useState } from "react";
import { formatCents, lineTotalCents, type PriceTier } from "@kornfield/shared";

export interface BuilderOption { name: string; values: string[] }

/**
 * Product configurator. Price tiers come from the catalog (price_tiers table once
 * the pricing import runs). Checkout arrives with the cart; until then the button
 * sends the configured item to the quote form.
 */
export function ProductBuilder({ name, tiers, options, engraving }: { name: string; tiers: PriceTier[]; options: BuilderOption[]; engraving: boolean }) {
  const [qty, setQty] = useState(1);
  const [chosen, setChosen] = useState<Record<string, string>>(() => Object.fromEntries(options.map((o) => [o.name, o.values[0]])));
  const total = useMemo(() => lineTotalCents(tiers, qty), [tiers, qty]);
  const summary = [name, ...Object.entries(chosen).map(([k, v]) => `${k}: ${v}`)].join(", ");
  const quoteHref = `/request-print-quote?product=${encodeURIComponent(`${qty} x ${summary}`)}`;
  return (
    <div className="mt-6 space-y-4 rounded-xl border border-slate-200 p-5">
      {options.map((o) => (
        <fieldset key={o.name}>
          <legend className="mb-2 text-sm font-semibold">{o.name}</legend>
          <div className="flex flex-wrap gap-2">
            {o.values.map((v) => (
              <button type="button" key={v} onClick={() => setChosen((c) => ({ ...c, [o.name]: v }))}
                className={`rounded-md border px-3 py-1.5 text-sm ${chosen[o.name] === v ? "border-brand bg-brand text-white" : "border-slate-300"}`}>{v}</button>
            ))}
          </div>
        </fieldset>
      ))}
      {engraving && <p className="text-sm text-slate-600">Engraving text is collected on the next step.</p>}
      <label className="block text-sm font-semibold">
        Quantity
        <input type="number" min={1} value={qty} onChange={(e) => setQty(Math.max(1, Number(e.target.value) || 1))} className="field w-32 font-normal" />
      </label>
      {tiers.length > 1 && (
        <div className="flex flex-wrap gap-1 text-xs">
          {[...tiers].sort((a, b) => a.minQty - b.minQty).map((t) => (
            <button type="button" key={t.minQty} onClick={() => setQty(t.minQty)} className="rounded-md border border-slate-200 px-2 py-1">{t.minQty}+ · {formatCents(t.unitPriceCents)} ea</button>
          ))}
        </div>
      )}
      <div className="flex items-end justify-between border-t border-slate-200 pt-4">
        <p className="text-3xl font-bold text-brand">{total != null ? formatCents(total) : "Price on request"}</p>
        <a href={quoteHref} className="btn-primary">{total != null ? "Order this" : "Request a price"}</a>
      </div>
    </div>
  );
}
