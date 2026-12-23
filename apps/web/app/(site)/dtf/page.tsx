import Link from "next/link";
import Image from "next/image";
import { PageHeader } from "@/components/PageHeader";
import { ProductGrid } from "@/components/ProductCard";
import { getCategoryBySlug, getProduct, getProducts } from "@/lib/catalog";

export const metadata = { title: "DTF Transfers", description: "Custom DTF transfers in Atlanta: upload a single image, build a gang sheet, or shop ready-to-press designs.", alternates: { canonical: "/dtf" } };

const options = [
  { slug: "upload-single-dtf-image-by-size", blurb: "One design, priced by size. Great for small runs." },
  { slug: "your-custom-dtf-gang-sheet", blurb: "Build a gang sheet online and fit as many designs as you like." },
  { slug: "upload-print-ready-gang-sheet", blurb: "Already have a print-ready sheet? Upload it and we print it." },
];

export default function Dtf() {
  const store = getCategoryBySlug("store-dtf-transfers")!;
  return (
    <>
      <PageHeader title="DTF transfers" intro="Direct-to-film transfers that press onto cotton, polyester and blends. Pick how you want to order." />
      <div className="container-k py-10">
        <div className="grid gap-6 md:grid-cols-3">
          {options.map((o) => {
            const p = getProduct(o.slug);
            if (!p) return null;
            return (
              <Link key={o.slug} href={`/product/${p.slug}`} className="overflow-hidden rounded-xl border border-slate-200 hover:shadow-lg">
                <div className="relative aspect-[4/3] bg-slate-50">{p.images[0] && <Image src={p.images[0].src} alt="" fill className="object-cover" sizes="33vw" />}</div>
                <div className="p-5"><h2 className="text-lg font-bold">{p.name}</h2><p className="mt-1 text-slate-600">{o.blurb}</p></div>
              </Link>
            );
          })}
        </div>
        <h2 className="mt-14 mb-6 text-2xl font-bold">Ready-to-press designs</h2>
        <ProductGrid items={getProducts({ categoryId: store.id }).items} />
      </div>
    </>
  );
}
