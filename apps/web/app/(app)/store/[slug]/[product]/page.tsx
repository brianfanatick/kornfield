import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PriceCalculator } from "@/components/PriceCalculator";
import { getStore } from "@/lib/stores";

export const metadata = { robots: { index: false, follow: false } };

export default async function StoreProduct({ params }: { params: Promise<{ slug: string; product: string }> }) {
  const { slug, product } = await params;
  const data = await getStore(slug);
  const p = data?.products.find((x) => x.slug === product);
  if (!data || !p) notFound();
  return (
    <>
      <nav className="mb-6 text-sm text-slate-600"><Link href={`/store/${slug}`} className="hover:text-brand-dark">← {data.store.name} store</Link></nav>
      <div className="grid gap-8 rounded-2xl bg-white p-6 md:grid-cols-2">
        <div className="relative aspect-square rounded-xl bg-slate-50">
          {p.images[0] && <Image src={p.images[0].src} alt={p.images[0].alt || p.name} fill priority sizes="50vw" className="object-contain p-6" />}
        </div>
        <div>
          <h1 className="text-2xl font-bold">{p.name}</h1>
          {p.sku && <p className="mt-1 text-slate-500">Item {p.sku}</p>}
          {p.shortDescription && <p className="mt-4 text-slate-700">{p.shortDescription}</p>}
          <PriceCalculator name={`${data.store.name}: ${p.name}`} pricing={p.pricing} basePriceCents={p.priceCents} />
        </div>
      </div>
      {p.description && <section className="mt-6 rounded-2xl bg-white p-6"><h2 className="font-bold">Details</h2><p className="mt-2 whitespace-pre-line text-sm text-slate-700">{p.description}</p></section>}
    </>
  );
}
