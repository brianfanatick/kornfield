import type { MetadataRoute } from "next";
import { site } from "@/lib/site";
import { categoryPath, getAllProducts, getCategories } from "@/lib/catalog";

export default function sitemap(): MetadataRoute.Sitemap {
  const pages = ["", "/shop", "/dtf", "/custom-design", "/awards", "/signs", "/request-print-quote", "/contact-us", "/about-us"];
  return [
    ...pages.map((p) => ({ url: `${site.url}${p}` })),
    ...getCategories().filter((c) => !c.group || c.group === "printed").map((c) => ({ url: `${site.url}${categoryPath(c)}` })),
    ...getAllProducts().filter((p) => !p.categoryIds.includes(550)).map((p) => ({ url: `${site.url}/product/${p.slug}` })),
  ];
}
