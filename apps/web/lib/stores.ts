import { supabaseServer } from "@/lib/supabase/server";
import type { Product } from "@/lib/catalog";
import { localMedia } from "@kornfield/shared";

export interface ClientStore {
  id: string;
  accountId: string;
  slug: string;
  name: string;
  tagline: string | null;
  welcome: string | null;
  logoUrl: string | null;
  brandColor: string | null;
}

type Row = {
  unit_price_cents: number | null;
  products: {
    id: number; slug: string; name: string; sku: string | null; woo_type: string | null;
    base_price_cents: number | null; short_description: string | null; description: string | null;
    images: string[] | null; image_alts: string[] | null; options: { name: string; values: string[] }[] | null; in_stock: boolean;
    product_variants: { options: Record<string, string>; price_cents: number | null }[];
  } | null;
};

/**
 * A client store and its products, read as the signed-in user. Row-level security
 * returns nothing unless the user is staff or a member of the store's account.
 */
export async function getStore(slug: string): Promise<{ store: ClientStore; products: Product[] } | null> {
  const supabase = await supabaseServer();
  const { data: s } = await supabase.from("client_stores")
    .select("id, account_id, slug, name, tagline, welcome, logo_url, brand_color").eq("slug", slug).eq("active", true).maybeSingle();
  if (!s) return null;
  const { data } = await supabase.from("account_products")
    .select("unit_price_cents, products(id, slug, name, sku, woo_type, base_price_cents, short_description, description, images, image_alts, options, in_stock, product_variants(options, price_cents))")
    .eq("account_id", s.account_id).order("sort_order");
  const products = ((data ?? []) as unknown as Row[]).flatMap(({ unit_price_cents, products: p }): Product[] => {
    if (!p) return [];
    const price = unit_price_cents ?? p.base_price_cents;
    const attributes = p.options ?? [];
    return [{
      id: p.id, slug: p.slug, name: p.name, sku: p.sku, type: p.woo_type ?? "simple", categoryIds: [],
      priceCents: price, regularPriceCents: p.base_price_cents, salePriceCents: null,
      shortDescription: p.short_description ?? "", description: p.description ?? "",
      images: (p.images ?? []).map((src, i) => ({ src: localMedia(src), alt: p.image_alts?.[i] ?? "" })), inStock: p.in_stock,
      pricing: attributes.length
        ? { kind: "variable", attributes, variations: p.product_variants.map((v) => ({ options: v.options, priceCents: unit_price_cents ?? v.price_cents })) }
        : { kind: "simple" },
    }];
  });
  return {
    store: { id: s.id, accountId: s.account_id, slug: s.slug, name: s.name, tagline: s.tagline, welcome: s.welcome, logoUrl: s.logo_url, brandColor: s.brand_color },
    products,
  };
}

export async function listStores() {
  const supabase = await supabaseServer();
  const { data } = await supabase.from("client_stores").select("id, slug, name, active, email_domains, account_id, accounts(name, terms)").order("name");
  return data ?? [];
}
