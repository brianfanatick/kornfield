import type { Metadata } from "next";
import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { categoryPath, formatPrice, fromPriceCents, getAllProducts, getCategoryById, getProduct } from "@/lib/catalog";
import { site } from "@/lib/site";
import { PriceCalculator } from "@/components/PriceCalculator";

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
    openGraph: { images: p.images.slice(0, 1).map((i) => i.src) },
  };
}

export default async function ProductPage({ params }: Props) {
  const p = getProduct((await params).slug);
  if (!p) notFound();
  const cats = p.categoryIds.map(getCategoryById).filter((c) => c && c.group !== "hidden");
  const from = fromPriceCents(p);
  const jsonLd = {
    "@context": "https://schema.org", "@type": "Product", name: p.name, sku: p.sku ?? undefined, image: p.images.map((i) => i.src),
    offers: from != null ? { "@type": "Offer", priceCurrency: "USD", price: (from / 100).toFixed(2), availability: p.inStock ? "https://schema.org/InStock" : "https://schema.org/OutOfStock" } : undefined,
  };
  return (
    <div className="container-k py-10">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }} />
      <nav className="mb-6 text-sm text-slate-600">
        <Link href="/" className="hover:text-brand">Home</Link>
        {cats.map((c) => c && <span key={c.id}> / <Link href={categoryPath(c)} className="hover:text-brand">{c.name}</Link></span>)}
      </nav>
      <div className="grid gap-10 md:grid-cols-2">
        <div>
          <div className="relative aspect-square rounded-xl border border-slate-200 bg-slate-50">
            {p.images[0] && <Image src={p.images[0].src} alt={p.images[0].alt || p.name} fill priority sizes="50vw" className="object-contain p-6" />}
          </div>
          {p.images.length > 1 && (
            <div className="mt-3 grid grid-cols-5 gap-2">
              {p.images.slice(1, 6).map((i) => (
                <div key={i.src} className="relative aspect-square rounded border border-slate-200 bg-slate-50"><Image src={i.src} alt={i.alt || p.name} fill sizes="10vw" className="object-contain p-1" /></div>
              ))}
            </div>
          )}
        </div>
        <div>
          <h1 className="text-3xl font-bold">{p.name}</h1>
          {p.sku && <p className="mt-1 text-slate-500">Item {p.sku}</p>}
          <p className="mt-4 text-2xl font-semibold text-brand">{formatPrice(p)}</p>
          {p.shortDescription && <p className="mt-4 text-slate-700">{p.shortDescription}</p>}
          {!p.inStock && <p className="mt-2 font-semibold text-amber-700">Currently out of stock. Call us for availability.</p>}
          <PriceCalculator name={p.name} pricing={p.pricing} basePriceCents={p.priceCents} />
          <div className="mt-4 flex flex-wrap gap-3 text-sm">
            <Link href={`/request-print-quote?product=${encodeURIComponent(p.name)}`} className="text-brand hover:underline">Need something custom? Request a quote</Link>
            <a href={site.phoneHref} className="text-brand hover:underline">Call {site.phone}</a>
          </div>
        </div>
      </div>
      {p.description && p.description !== p.shortDescription && (
        <section className="mt-12 max-w-3xl">
          <h2 className="text-xl font-bold">Details</h2>
          <p className="mt-3 whitespace-pre-line text-slate-700">{p.description}</p>
        </section>
      )}
    </div>
  );
}
