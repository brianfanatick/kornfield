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

// ---------------------------------------------------------------------------
// Print products (wp2print). Prices are totals per exact option combination
// and quantity break; finishing is added on top.

export interface MatrixRow {
  quantity: number;
  options: Record<string, string>;
  totalCents: number;
}

const matches = (rowOpts: Record<string, string>, chosen: Record<string, string>) =>
  Object.entries(rowOpts).every(([k, v]) => chosen[k] === v);

/** Total for a print product at an exact quantity break, or null if that combination isn't priced. */
export function printTotalCents(rows: MatrixRow[], chosen: Record<string, string>, quantity: number): number | null {
  const row = rows.find((r) => r.quantity === quantity && matches(r.options, chosen));
  return row ? row.totalCents : null;
}

/**
 * Finishing surcharge (coating, folding, grommets...). A finishing row lists the
 * finishing choice and sometimes the size it applies to; every listed option must match.
 * Returns 0 when no finishing is chosen or nothing is listed.
 */
export function finishingCents(rows: MatrixRow[], chosen: Record<string, string>, finishingKeys: string[], quantity: number): number | null {
  let sum = 0;
  for (const key of finishingKeys) {
    if (!chosen[key]) continue;
    const candidates = rows.filter((r) => r.options[key] === chosen[key] && r.quantity === quantity && matches(r.options, chosen));
    if (!candidates.length) {
      const anyForKey = rows.some((r) => r.options[key] === chosen[key]);
      if (anyForKey) return null; // priced for other quantities/sizes only
      continue;
    }
    sum += candidates[0].totalCents;
  }
  return sum;
}

/**
 * Area-priced products (banners): breaks are square inches, the price at a break
 * sets a per-square-inch rate that applies from that size up.
 */
export function areaTotalCents(breaks: { sqIn: number; totalCents: number }[], widthIn: number, heightIn: number): number | null {
  const area = widthIn * heightIn;
  if (!breaks.length || !(area > 0)) return null;
  const sorted = [...breaks].sort((a, b) => a.sqIn - b.sqIn);
  let rate = sorted[0].totalCents / sorted[0].sqIn;
  for (const b of sorted) if (area >= b.sqIn) rate = b.totalCents / b.sqIn;
  return Math.round(Math.max(area, sorted[0].sqIn) * rate);
}

// ---------------------------------------------------------------------------
// Option-form products (signs, banners, displays): each chosen option adds a fixed amount.

export interface AddonField {
  field: string;
  required: boolean;
  options: { value: string; priceCents: number | null }[];
}

export function addonTotalCents(fields: AddonField[], chosen: Record<string, string>): number {
  return fields.reduce((sum, f) => sum + (f.options.find((o) => o.value === chosen[f.field])?.priceCents ?? 0), 0);
}
