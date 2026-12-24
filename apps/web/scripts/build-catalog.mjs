// Compiles the kornfieldonline.com export (supabase/seed/catalog/) into the compact
// catalog the web app reads (data/catalog.json). Runs before dev, build and typecheck.
// Once Supabase is live, lib/catalog.ts reads the same shape from the database.
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";

const src = new URL("../../../supabase/seed/catalog/", import.meta.url);
const read = (f) => JSON.parse(readFileSync(new URL(f, src), "utf8"));
const cents = (v) => (v === null || v === undefined || v === "" ? null : Math.round(Number(v) * 100));
// Product photos were copied into public/media (see packages/shared/src/media.ts).
const WP_UPLOADS = /^https?:\/\/(?:www\.)?kornfieldonline\.com\/wp-content\/uploads\/(.+?)\.[a-z0-9]+$/i;
const media = (u) => {
  const m = WP_UPLOADS.exec(u ?? "");
  return m && existsSync(new URL(`../public/media/${m[1]}.webp`, import.meta.url)) ? `/media/${m[1]}.webp` : u;
};
const clean = (s) => (s ?? "").replace(/\s+/g, " ").trim();

const cats = read("categories.json");
const prods = read("products.json");
const print = read("print-pricing.json");

const printById = new Map(print.products.map((p) => [p.product_id, p]));
const rowsFor = (list, id) => list.filter((r) => Number(r.product_id) === id).map((r) => ({ quantity: Number(r.quantity), options: r.options, totalCents: cents(r.price) }));
const catBySlug = new Map(cats.map((c) => [c.slug, c]));

const products = prods.map((p) => {
  const pp = printById.get(p.id);
  let pricing = { kind: "simple" };
  if (pp && pp.pricing === "area") {
    pricing = {
      kind: "area",
      options: pp.options,
      finishing: pp.finishing,
      breaks: rowsFor(print.prices, p.id).map((r) => ({ sqIn: r.quantity, totalCents: r.totalCents })),
      finishingRows: rowsFor(print.finishing_prices, p.id),
    };
  } else if (pp) {
    pricing = {
      kind: "print",
      quantities: pp.quantity_breaks.map(Number),
      options: pp.options,
      finishing: pp.finishing,
      rows: rowsFor(print.prices, p.id),
      finishingRows: rowsFor(print.finishing_prices, p.id),
    };
  } else if (p.variations?.length) {
    pricing = { kind: "variable", attributes: p.attributes, variations: p.variations.map((v) => ({ options: v.options, priceCents: cents(v.price) })) };
  } else if (p.addons?.length) {
    pricing = {
      kind: "addons",
      fields: p.addons.filter((f) => f.options?.length).map((f) => ({
        field: clean(f.field).replace(/:$/, ""), required: !!f.required,
        options: f.options.map((o) => ({ value: clean(o.value), priceCents: cents(o.price) })),
      })),
    };
  } else if (p.attributes?.length && p.type === "variable") {
    pricing = { kind: "variable", attributes: p.attributes, variations: [] };
  }
  return {
    id: p.id, slug: p.slug, name: clean(p.name), sku: p.sku || null, type: p.type,
    categoryIds: [...new Set((p.category_slugs ?? []).map((s) => catBySlug.get(s)?.id).filter(Boolean))],
    priceCents: cents(p.price) || null,
    regularPriceCents: cents(p.regular_price) || null,
    salePriceCents: cents(p.sale_price),
    shortDescription: clean(p.short_description),
    description: clean(p.description),
    images: (p.images ?? []).map((i) => ({ src: media(i.src), alt: i.alt ?? "" })),
    inStock: p.in_stock !== false,
    pricing,
  };
});

const countIn = (id) => products.filter((p) => p.categoryIds.includes(id)).length;
const categories = cats.map((c) => ({ id: c.id, slug: c.slug, name: clean(c.name).replace(/&amp;/g, "&"), parent: c.parent || 0, description: clean(c.description), count: countIn(c.id) }));

mkdirSync(new URL("../data/", import.meta.url), { recursive: true });
writeFileSync(new URL("../data/catalog.json", import.meta.url), JSON.stringify({ generatedFrom: "supabase/seed/catalog", categories, products }));
const kinds = products.reduce((m, p) => ((m[p.pricing.kind] = (m[p.pricing.kind] ?? 0) + 1), m), {});
console.log(`catalog: ${categories.length} categories, ${products.length} products`, kinds);
