import type { MetadataRoute } from "next";
import { site } from "@/lib/site";

export default function robots(): MetadataRoute.Robots {
  if (site.isStaging) return { rules: { userAgent: "*", disallow: "/" } };
  return { rules: { userAgent: "*", allow: "/", disallow: ["/api/", "/store/", "/account", "/admin", "/vendor"] }, sitemap: `${site.url}/sitemap.xml` };
}
