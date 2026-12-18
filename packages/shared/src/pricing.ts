export interface PriceTier {
  minQty: number;
  unitPriceCents: number;
}

/** Unit price for a quantity: the highest tier whose minimum the quantity reaches. */
export function unitPriceFor(tiers: PriceTier[], qty: number): number | null {
  if (!tiers.length || qty < 1) return null;
  const sorted = [...tiers].sort((a, b) => a.minQty - b.minQty);
  let price = sorted[0].unitPriceCents;
  for (const t of sorted) if (qty >= t.minQty) price = t.unitPriceCents;
  return price;
}

export function lineTotalCents(tiers: PriceTier[], qty: number): number | null {
  const unit = unitPriceFor(tiers, qty);
  return unit == null ? null : unit * qty;
}
