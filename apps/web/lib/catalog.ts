import categoriesData from "@/data/categories.json";
import productsData from "@/data/products.json";

export type CategoryGroup = "printed" | "client-store" | "hidden";

export interface Category {
  id: number;
  slug: string;
  name: string;
  parent: number;
  count: number;
  group?: CategoryGroup;
}

export interface Product {
  id: number;
  slug: string;
  name: string;
  sku: string | null;
  /** Starting price in USD. null means price on request (quote). */
  price: number | null;
  /** WooCommerce product type: simple, variable, or wp2print fixed/area pricing. */
  type: string;
  categoryIds: number[];
  images: string[];
  shortDescription: string;
  attributes: { name: string; values: string[] }[];
}

const categories = categoriesData as Category[];
const products = (productsData as { products: Product[] }).products;

export const catalogSource = (productsData as { source: string; generatedAt: string });

export function getCategories(opts: { includeHidden?: boolean } = {}) {
  return categories.filter((c) => opts.includeHidden || c.group !== "hidden");
}

export function getCategoryBySlug(slug: string) {
  return categories.find((c) => c.slug === slug);
}

export function getCategoryById(id: number) {
  return categories.find((c) => c.id === id);
}

export function getChildren(parentId: number) {
  return categories.filter((c) => c.parent === parentId);
}

export function getPrintedCategories() {
  return categories.filter((c) => c.group === "printed");
}

/** URL path that matches the WordPress permalink, so SEO carries over. */
export function categoryPath(c: Category) {
  const parent = c.parent ? getCategoryById(c.parent) : undefined;
  return parent
    ? `/product-category/${parent.slug}/${c.slug}`
    : `/product-category/${c.slug}`;
}

export function getProducts(opts: { categoryId?: number; q?: string; limit?: number; offset?: number } = {}) {
  let list = products;
  if (opts.categoryId) {
    const ids = new Set([opts.categoryId, ...getChildren(opts.categoryId).map((c) => c.id)]);
    list = list.filter((p) => p.categoryIds.some((id) => ids.has(id)));
  }
  if (opts.q) {
    const q = opts.q.toLowerCase();
    list = list.filter((p) => p.name.toLowerCase().includes(q) || p.sku?.toLowerCase().includes(q));
  }
  const total = list.length;
  const offset = opts.offset ?? 0;
  return { total, items: list.slice(offset, opts.limit ? offset + opts.limit : undefined) };
}

export function getProduct(slug: string) {
  return products.find((p) => p.slug === slug);
}

export function getAllProducts() {
  return products;
}

export function formatPrice(p: Product) {
  if (p.price == null) return "Request a quote";
  const from = p.type === "variable" || p.type === "fixed" || p.type === "area";
  return `${from ? "From " : ""}$${p.price.toFixed(2)}`;
}
