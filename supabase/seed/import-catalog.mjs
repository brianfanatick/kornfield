#!/usr/bin/env node
/**
 * Loads the kornfieldonline.com catalog export (supabase/seed/catalog/) into Supabase.
 * Safe to re-run: every row is upserted by its WooCommerce id, and pricing rows are
 * replaced per product. WooCommerce ids are kept as our ids so old links map 1:1.
 *
 *   node supabase/seed/import-catalog.mjs --dry-run      # check the files, write nothing
 *   node supabase/seed/import-catalog.mjs --sql out/     # SQL files to paste into the SQL Editor instead
 *   SUPABASE_URL=... SUPABASE_SERVICE_ROLE_KEY=... node supabase/seed/import-catalog.mjs
 *
 * The service role key bypasses row-level security: run this from your own machine
 * against staging first. Never put that key in the web app or in git.
 */
import { readFileSync } from "node:fs";
import { createClient } from "@supabase/supabase-js";

const dir = new URL("./catalog/", import.meta.url);
const read = (f) => readFileSync(new URL(f, dir), "utf8");
const cents = (v) => (v === null || v === undefined || v === "" ? null : Math.round(Number(v) * 100));
const dryRun = process.argv.includes("--dry-run");

function parseCsv(text) {
  const rows = [];
  let row = [], field = "", quoted = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"' && text[i + 1] === '"') { field += '"'; i++; }
      else if (c === '"') quoted = false;
      else field += c;
    } else if (c === '"') quoted = true;
    else if (c === ",") { row.push(field); field = ""; }
    else if (c === "\n" || c === "\r") {
      if (c === "\r" && text[i + 1] === "\n") i++;
      row.push(field); rows.push(row); row = []; field = "";
    } else field += c;
  }
  if (field || row.length) { row.push(field); rows.push(row); }
  const [head, ...body] = rows.filter((r) => r.length > 1 || r[0]);
  return body.map((r) => Object.fromEntries(head.map((h, i) => [h, r[i] ?? ""])));
}

// ---------- build rows
const categoriesIn = JSON.parse(read("categories.json"));
const productsIn = JSON.parse(read("products.json"));
const printIn = JSON.parse(read("print-pricing.json"));
const addonsIn = parseCsv(read("addon-pricing.csv"));

const catIdBySlug = new Map(categoriesIn.map((c) => [c.slug, c.id]));
// Parents first so the parent_id foreign key is satisfied.
const depth = (c) => (c.parent ? 1 + depth(categoriesIn.find((p) => p.id === c.parent) ?? { parent: 0 }) : 0);
const categories = [...categoriesIn].sort((a, b) => depth(a) - depth(b)).map((c) => ({
  id: c.id, woo_id: c.id, slug: c.slug, name: c.name, description: c.description || null, parent_id: c.parent || null,
}));

const products = productsIn.map((p) => {
  const catIds = (p.category_slugs ?? []).map((s) => catIdBySlug.get(s)).filter(Boolean);
  return {
    id: p.id, woo_id: p.id, slug: p.slug, name: p.name, sku: p.sku || null,
    category_id: catIds[0] ?? null,
    woo_type: p.type,
    base_price_cents: cents(p.price),
    regular_price_cents: cents(p.regular_price),
    sale_price_cents: cents(p.sale_price),
    short_description: p.short_description || null,
    description: p.description || null,
    description_html: process.argv.includes("--lean") ? null : p.description_html || null,
    images: (p.images ?? []).map((i) => i.src),
    image_alts: (p.images ?? []).map((i) => i.alt ?? ""),
    options: p.attributes ?? [],
    in_stock: p.in_stock !== false,
    woo_url: p.woo_url ?? null,
    active: true,
  };
});
const productIds = new Set(products.map((p) => p.id));

const productCategories = productsIn.flatMap((p) =>
  [...new Set((p.category_slugs ?? []).map((s) => catIdBySlug.get(s)).filter(Boolean))].map((category_id) => ({ product_id: p.id, category_id })));

const variants = productsIn.flatMap((p) => (p.variations ?? []).map((v) => ({
  product_id: p.id, woo_id: v.id, options: v.options, price_cents: cents(v.price), sku: v.sku || null,
})));

const known = (r) => productIds.has(Number(r.product_id));
const printPrices = printIn.prices.filter(known).map((r) => ({ product_id: Number(r.product_id), quantity: Number(r.quantity), options: r.options, total_cents: cents(r.price) }));
const finishingPrices = printIn.finishing_prices.filter(known).map((r) => ({ product_id: Number(r.product_id), quantity: Number(r.quantity), options: r.options, total_cents: cents(r.price) }));
const addons = addonsIn.filter(known).map((r, i) => ({
  product_id: Number(r.product_id), field: r.field.replace(/:\s*$/, ""), option: r.option, price_cents: cents(r.price), pricing: r.pricing || null, sort_order: i,
}));

// Client stores: products only that client's members can see, at the store's prices.
// Kornfield sets terms and email_domains per store in the admin later; nothing is guessed here.
const storeFiles = [{ file: "client-store-pfcu.json", slug: "pfcu", name: "Platinum Federal Credit Union", tagline: "Branded apparel and gifts for the Platinum team" }];
const stores = storeFiles.map((s) => {
  const data = JSON.parse(read(s.file));
  const rows = data.products.map((p, i) => ({
    product: {
      id: p.id, woo_id: p.id, slug: p.slug, name: p.name, sku: p.sku || null, category_id: null, woo_type: p.type,
      base_price_cents: cents(p.price), regular_price_cents: cents(p.regular_price), sale_price_cents: null,
      short_description: p.short_description || null, description: p.description || null, description_html: p.description_html || null,
      images: (p.images ?? []).map((x) => x.src), image_alts: (p.images ?? []).map((x) => x.alt ?? ""),
      options: p.attributes ?? [], in_stock: true, woo_url: p.woo_url ?? null, active: true, visibility: "client",
    },
    variants: (p.variations ?? []).map((v) => ({ product_id: p.id, woo_id: v.id, options: v.options, price_cents: cents(v.price), sku: v.sku || null })),
    link: { product_id: p.id, unit_price_cents: cents(p.price), sort_order: i },
  }));
  return { ...s, rows };
});

const skipped = {
  print: printIn.prices.length - printPrices.length,
  finishing: printIn.finishing_prices.length - finishingPrices.length,
  addons: addonsIn.length - addons.length,
};

console.log(`categories ${categories.length}, products ${products.length}, product-categories ${productCategories.length}, variants ${variants.length}`);
console.log(`print prices ${printPrices.length}, finishing prices ${finishingPrices.length}, sign/banner add-ons ${addons.length}`);
for (const st of stores) console.log(`client store ${st.slug}: ${st.rows.length} products, ${st.rows.reduce((n, r) => n + r.variants.length, 0)} variants`);
if (skipped.print || skipped.finishing || skipped.addons) console.log("skipped (product not in export, e.g. client store):", skipped);
if (dryRun) process.exit(0);

// ---------- or write SQL files to paste into the Supabase SQL Editor (no service key needed)
const sqlIdx = process.argv.indexOf("--sql");
if (sqlIdx > 0) {
  const { mkdirSync, writeFileSync } = await import("node:fs");
  const out = process.argv[sqlIdx + 1] ?? "catalog-sql";
  mkdirSync(out, { recursive: true });
  const lit = (v) => v === null || v === undefined ? "null"
    : typeof v === "number" || typeof v === "boolean" ? String(v)
    : Array.isArray(v) && v.every((x) => typeof x === "string") && v.length ? `array[${v.map(lit).join(",")}]::text[]`
    : Array.isArray(v) && !v.length ? "'{}'"
    : typeof v === "object" ? `${lit(JSON.stringify(v))}::jsonb`
    : `'${String(v).replace(/'/g, "''")}'`;
  const jsonCols = new Set(["options"]);
  const insert = (table, rows, conflict) => {
    if (!rows.length) return "";
    const cols = Object.keys(rows[0]);
    const vals = rows.map((r) => `(${cols.map((c) => (jsonCols.has(c) && Array.isArray(r[c]) && !r[c].length ? "'[]'::jsonb" : jsonCols.has(c) ? `${lit(JSON.stringify(r[c]))}::jsonb` : lit(r[c]))).join(",")})`);
    const set = cols.filter((c) => c !== conflict).map((c) => `${c} = excluded.${c}`).join(", ");
    return `insert into ${table} (${cols.join(",")}) values\n${vals.join(",\n")}\n${conflict ? `on conflict (${conflict}) do update set ${set}` : ""};\n`;
  };
  const chunks = (rows, n) => Array.from({ length: Math.ceil(rows.length / n) }, (_, i) => rows.slice(i * n, i * n + n));
  const files = [];
  const add = (sql) => files.push(`begin;\n${sql}commit;\n`);
  add(insert("categories", categories, "id"));
  for (const c of chunks(products, 120)) add(insert("products", c, "id"));
  const ids = products.map((p) => p.id).join(",");
  add(`delete from product_categories where product_id in (${ids});\n` + insert("product_categories", productCategories, "") +
      insert("product_variants", variants, "woo_id") +
      `delete from print_prices where product_id in (${ids});\ndelete from finishing_prices where product_id in (${ids});\ndelete from product_addons where product_id in (${ids});\n` +
      insert("print_prices", printPrices, "") + insert("finishing_prices", finishingPrices, "") + insert("product_addons", addons, ""));
  for (const st of stores) {
    add(`insert into accounts (name, kind, is_member) select ${lit(st.name)}, 'business', true where not exists (select 1 from client_stores where slug = ${lit(st.slug)});\n` +
      `insert into client_stores (account_id, slug, name, tagline) select id, ${lit(st.slug)}, ${lit(st.name)}, ${lit(st.tagline)} from accounts where name = ${lit(st.name)} and not exists (select 1 from client_stores where slug = ${lit(st.slug)}) order by created_at desc limit 1;\n` +
      insert("products", st.rows.map((r) => r.product), "id") +
      insert("product_variants", st.rows.flatMap((r) => r.variants), "woo_id") +
      insert("account_products", st.rows.map((r) => ({ ...r.link, account_id: "__ACCT__" })), "account_id,product_id").replace(/'__ACCT__'/g, `(select account_id from client_stores where slug = ${lit(st.slug)})`).replace(/on conflict \(account_id,product_id\) do update set .*/, "on conflict (account_id, product_id) do update set unit_price_cents = excluded.unit_price_cents, sort_order = excluded.sort_order;"));
  }
  add("select sync_catalog_sequences();\n");
  files.forEach((f, i) => writeFileSync(`${out}/${String(i + 1).padStart(2, "0")}.sql`, f));
  console.log(`wrote ${files.length} SQL files to ${out}`);
  process.exit(0);
}

// ---------- write
const url = process.env.SUPABASE_URL, key = process.env.SUPABASE_SERVICE_ROLE_KEY;
if (!url || !key) {
  console.error("Set SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY (staging project first), or pass --dry-run.");
  process.exit(1);
}
const db = createClient(url, key, { auth: { persistSession: false } });

async function upsert(table, rows, onConflict) {
  for (let i = 0; i < rows.length; i += 500) {
    const { error } = await db.from(table).upsert(rows.slice(i, i + 500), { onConflict });
    if (error) throw new Error(`${table}: ${error.message}`);
  }
  console.log(`  ${table}: ${rows.length}`);
}

async function replaceFor(table, rows) {
  const ids = [...new Set(rows.map((r) => r.product_id))];
  if (ids.length) {
    const { error } = await db.from(table).delete().in("product_id", ids);
    if (error) throw new Error(`${table} delete: ${error.message}`);
  }
  for (let i = 0; i < rows.length; i += 500) {
    const { error } = await db.from(table).insert(rows.slice(i, i + 500));
    if (error) throw new Error(`${table}: ${error.message}`);
  }
  console.log(`  ${table}: ${rows.length}`);
}

await upsert("categories", categories, "id");
await upsert("products", products, "id");
await replaceFor("product_categories", productCategories);
await upsert("product_variants", variants, "woo_id");
await replaceFor("print_prices", printPrices);
await replaceFor("finishing_prices", finishingPrices);
await replaceFor("product_addons", addons);
for (const st of stores) {
  let { data: store } = await db.from("client_stores").select("id, account_id").eq("slug", st.slug).maybeSingle();
  if (!store) {
    const { data: acct, error: e1 } = await db.from("accounts").insert({ name: st.name, kind: "business", is_member: true }).select("id").single();
    if (e1) throw new Error(`accounts: ${e1.message}`);
    const { data: created, error: e2 } = await db.from("client_stores").insert({ account_id: acct.id, slug: st.slug, name: st.name, tagline: st.tagline }).select("id, account_id").single();
    if (e2) throw new Error(`client_stores: ${e2.message}`);
    store = created;
  }
  await upsert("products", st.rows.map((r) => r.product), "id");
  await upsert("product_variants", st.rows.flatMap((r) => r.variants), "woo_id");
  await upsert("account_products", st.rows.map((r) => ({ ...r.link, account_id: store.account_id })), "account_id,product_id");
  console.log(`  client store ${st.slug}: ready`);
}
// Keep the id sequences ahead of the imported WooCommerce ids.
const { error } = await db.rpc("sync_catalog_sequences");
if (error) console.warn("sequence sync skipped:", error.message);
console.log("done");
