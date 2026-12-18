// Pulls the full public catalog from the live WooCommerce Store API into data/.
// Usage: WOO_URL=https://kornfieldonline.com npm run import:woo
import { writeFileSync } from "node:fs";
const BASE = (process.env.WOO_URL || "https://kornfieldonline.com").replace(/\/$/, "");
const decode = (s = "") => s.replace(/<[^>]+>/g, " ").replace(/&#8211;/g, "–").replace(/&#8217;/g, "'").replace(/&amp;/g, "&").replace(/&#038;/g, "&").replace(/&quot;/g, '"').replace(/\s+/g, " ").trim();
async function getAll(path) {
  const out = [];
  for (let page = 1; ; page++) {
    const res = await fetch(`${BASE}${path}${path.includes("?") ? "&" : "?"}per_page=100&page=${page}`);
    if (!res.ok) throw new Error(`${res.status} on ${path} page ${page}`);
    const batch = await res.json();
    out.push(...batch);
    if (batch.length < 100) return out;
  }
}
const cats = await getAll("/wp-json/wc/store/v1/products/categories");
const prods = await getAll("/wp-json/wc/store/v1/products");
const products = prods.map((p) => ({
  id: p.id, slug: p.slug, name: decode(p.name), sku: p.sku || null,
  price: p.prices?.price ? Number(p.prices.price) / 10 ** p.prices.currency_minor_unit : null,
  type: p.type, categoryIds: p.categories.map((c) => c.id),
  images: p.images.map((i) => i.src), shortDescription: decode(p.short_description),
  attributes: p.attributes.map((a) => ({ name: a.name, values: a.terms.map((t) => decode(t.name)) })),
}));
writeFileSync(new URL("../data/products.json", import.meta.url), JSON.stringify({ source: BASE, generatedAt: new Date().toISOString(), products }, null, 1));
writeFileSync(new URL("../data/woo-categories.raw.json", import.meta.url), JSON.stringify(cats.map((c) => ({ id: c.id, slug: c.slug, name: decode(c.name), parent: c.parent, count: c.count })), null, 1));
console.log(`imported ${products.length} products and ${cats.length} categories from ${BASE}`);
