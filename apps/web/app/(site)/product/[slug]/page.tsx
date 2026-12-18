import type { Metadata } from "next";
import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { categoryPath, formatPrice, getAllProducts, getCategoryById, getProduct } from "@/lib/catalog";
import { site } from "@/lib/site";
import { ProductBuilder, type BuilderOption } from "@/components/ProductBuilder";

function optionsFor(p: { attributes: { name: string; values: string[] }[]; categoryIds: number[] }): BuilderOption[] {
  if (p.attributes.length) return p.attributes;
  const c = new Set(p.categoryIds);
  if (c.has(514)) return [{ name: "Size", values: ["2 x 4 ft", "3 x 6 ft", "4 x 8 ft", "Custom"] }, { name: "Finishing", values: ["Hem + grommets", "Pole pockets", "None"] }];
  if (c.has(550) || c.has(355)) return [{ name: "Size", values: ["S", "M", "L", "XL", "2XL"] }, { name: "Print", values: ["Front", "Front + back"] }];
  if (c.has(552)) return [{ name: "Size", values: ["Adult 11 in", "Youth 8 in", "Pocket 4 in"] }];
  if ([249, 250, 252, 254, 256, 257, 263, 264].some((id) => c.has(id))) return [{ name: "Paper", values: ["Standard", "Premium thick", "Gloss"] }, { name: "Sides", values: ["Front only", "Front + back"] }];
  return [];
}

type Props = { params: Promise<{ slug: string }> };

export function generateStaticParams() {
  return getAllProducts().map((p) => ({ slug: p.slug }));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const p = getProduct((await params).slug);
  if (!p) return {};
  return {
    title: p.name,
    description: p.shortDescription || `${p.name}${p.sku ? ` (item ${p.sku})` : ""}, customized and produced by Kornfield Printing in Atlanta, GA.`,
    alternates: { canonical: `/product/${p.slug}` },
    openGraph: { images: p.images.slice(0, 1) },
  };
}

export default async function ProductPage({ params }: Props) {
  const p = getProduct((await params).slug);
  if (!p) notFound();
  const cats = p.categoryIds.map(getCategoryById).filter((c) => c && c.group !== "hidden");
  const jsonLd = {
    "@context": "https://schema.org", "@type": "Product", name: p.name, sku: p.sku ?? undefined, image: p.images,
    offers: p.price != null ? { "@type": "Offer", priceCurrency: "USD", price: p.price, availability: "https://schema.org/InStock" } : undefined,
  };
  return (
    <div className="container-k py-10">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }} />
      <nav className="mb-6 text-sm text-slate-600">
        <Link href="/" className="hover:text-brand">Home</Link>
        {cats.map((c) => c && <span key={c.id}> / <Link href={categoryPath(c)} className="hover:text-brand">{c.name}</Link></span>)}
      </nav>
      <div className="grid gap-10 md:grid-cols-2">
        <div className="relative aspect-square rounded-xl border border-slate-200 bg-slate-50">
          {p.images[0] && <Image src={p.images[0]} alt={p.name} fill priority sizes="50vw" className="object-contain p-6" />}
        </div>
        <div>
          <h1 className="text-3xl font-bold">{p.name}</h1>
          {p.sku && <p className="mt-1 text-slate-500">Item {p.sku}</p>}
          <p className="mt-4 text-2xl font-semibold text-brand">{formatPrice(p)}</p>
          {p.shortDescription && <p className="mt-4 text-slate-700">{p.shortDescription}</p>}
          {p.attributes.map((a) => (
            <p key={a.name} className="mt-3 text-sm"><strong>{a.name}:</strong> {a.values.join(", ")}</p>
          ))}
          <ProductBuilder name={p.name} tiers={p.price != null && p.type !== "fixed" && p.type !== "area" ? [{ minQty: 1, unitPriceCents: Math.round(p.price * 100) }] : []} options={optionsFor(p)} engraving={p.categoryIds.some((id) => id === 356 || id === 490)} />
          <div className="mt-4 flex flex-wrap gap-3 text-sm">
            <Link href={`/request-print-quote?product=${encodeURIComponent(p.name)}`} className="text-brand hover:underline">Need something custom? Request a quote</Link>
            <a href={site.phoneHref} className="text-brand hover:underline">Call {site.phone}</a>
          </div>
        </div>
      </div>
    </div>
  );
}
