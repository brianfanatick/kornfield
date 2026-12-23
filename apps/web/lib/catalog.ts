/**
 * Catalog read layer. Today it reads data/catalog.json, compiled from the
 * kornfieldonline.com export by scripts/build-catalog.mjs. When Supabase is
 * live these functions switch to database queries with the same shapes.
 */
import data from "@/data/catalog.json";
import { formatCents, type AddonField, type MatrixRow } from "@kornfield/shared";

export type CategoryGroup = "main" | "printed" | "hidden";

export interface Category {
  id: number;
  slug: string;
  name: string;
  parent: number;
  description: string;
  count: number;
  group: CategoryGroup;
}

export type Pricing =
  | { kind: "simple" }
  | { kind: "variable"; attributes: { name: string; values: string[] }[]; variations: { options: Record<string, string>; priceCents: number | null }[] }
  | { kind: "print"; quantities: number[]; options: Record<string, string[]>; finishing: Record<string, string[]>; rows: MatrixRow[]; finishingRows: MatrixRow[] }
  | { kind: "area"; options: Record<string, string[]>; finishing: Record<string, string[]>; breaks: { sqIn: number; totalCents: number }[]; finishingRows: MatrixRow[] }
  | { kind: "addons"; fields: AddonField[] };

export interface Product {
  id: number;
  slug: string;
  name: string;
  sku: string | null;
  type: string;
  categoryIds: number[];
  priceCents: number | null;
  regularPriceCents: number | null;
  salePriceCents: number | null;
  shortDescription: string;
  description: string;
  images: { src: string; alt: string }[];
  inStock: boolean;
  pricing: Pricing;
}

/** Main departments; every other top-level category is a printed product line. */
const MAIN = new Set(["awards", "plaques", "signs", "store-dtf-transfers"]);
const HIDDEN = new Set(["uncategorized", "custom-design"]);

const rawCats = data.categories as Omit<Category, "group">[];
const categories: Category[] = rawCats.map((c) => {
  const top = c.parent ? rawCats.find((p) => p.id === c.parent) : c;
  const slug = top?.slug ?? c.slug;
  return { ...c, group: HIDDEN.has(slug) ? "hidden" : MAIN.has(slug) ? "main" : "printed" };
});
const products = data.products as unknown as Product[];
const bySlug = new Map(products.map((p) => [p.slug, p]));

export function getCategories(opts: { includeHidden?: boolean } = {}) {
  return categories.filter((c) => opts.includeHidden || c.group !== "hidden");
}
export const getCategoryBySlug = (slug: string) => categories.find((c) => c.slug === slug);
export const getCategoryById = (id: number) => categories.find((c) => c.id === id);
export const getChildren = (parentId: number) => categories.filter((c) => c.parent === parentId).sort((a, b) => a.name.localeCompare(b.name));
export const getPrintedCategories = () => categories.filter((c) => c.group === "printed" && c.count > 0).sort((a, b) => a.name.localeCompare(b.name));

/** URL path matching the WordPress permalink, so search rankings carry over. */
export function categoryPath(c: Category) {
  const parent = c.parent ? getCategoryById(c.parent) : undefined;
  return parent ? `/product-category/${parent.slug}/${c.slug}` : `/product-category/${c.slug}`;
}

export function getProducts(opts: { categoryId?: number; q?: string; limit?: number; offset?: number; sort?: "name" | "price-asc" | "price-desc" } = {}) {
  let list = products;
  if (opts.categoryId) {
    const ids = new Set([opts.categoryId, ...getChildren(opts.categoryId).map((c) => c.id)]);
    list = list.filter((p) => p.categoryIds.some((id) => ids.has(id)));
  }
  if (opts.q) {
    const q = opts.q.toLowerCase();
    list = list.filter((p) => p.name.toLowerCase().includes(q) || p.sku?.toLowerCase().includes(q));
  }
  if (opts.sort === "name") list = [...list].sort((a, b) => a.name.localeCompare(b.name));
  if (opts.sort?.startsWith("price")) {
    const dir = opts.sort === "price-asc" ? 1 : -1;
    list = [...list].sort((a, b) => ((fromPriceCents(a) ?? 1e12) - (fromPriceCents(b) ?? 1e12)) * dir);
  }
  const total = list.length;
  const offset = opts.offset ?? 0;
  return { total, items: list.slice(offset, opts.limit ? offset + opts.limit : undefined) };
}

export const getProduct = (slug: string) => bySlug.get(slug);
export const getAllProducts = () => products;

/** Lowest price a customer can pay for this product, or null for quote-only. */
export function fromPriceCents(p: Product): number | null {
  const pr = p.pricing;
  const min = (xs: (number | null)[]) => {
    const v = xs.filter((x): x is number => x != null && x > 0);
    return v.length ? Math.min(...v) : null;
  };
  switch (pr.kind) {
    case "print": return min(pr.rows.map((r) => r.totalCents));
    case "area": return min(pr.breaks.map((b) => b.totalCents));
    case "variable": return min(pr.variations.map((v) => v.priceCents)) ?? p.priceCents;
    case "addons": {
      const req = pr.fields.filter((f) => f.required);
      // Cheapest choice per required field; a free option counts as zero.
      const total = req.reduce((s, f) => s + Math.min(...f.options.map((o) => o.priceCents ?? 0)), 0);
      return total > 0 ? total + (p.priceCents ?? 0) : p.priceCents;
    }
    default: return p.priceCents;
  }
}

export function formatPrice(p: Product) {
  const c = fromPriceCents(p);
  if (c == null) return "Request a quote";
  return `${p.pricing.kind === "simple" ? "" : "From "}${formatCents(c)}`;
}
