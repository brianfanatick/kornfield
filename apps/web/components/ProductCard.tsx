import Image from "next/image";
import Link from "next/link";
import { formatPrice, type Product } from "@/lib/catalog";

export function ProductCard({ p }: { p: Product }) {
  return (
    <Link href={`/product/${p.slug}`} className="group flex flex-col overflow-hidden rounded-lg border border-slate-200 bg-white transition hover:shadow-md">
      <div className="relative aspect-square bg-slate-50">
        {p.images[0] ? (
          <Image src={p.images[0].src} alt={p.images[0].alt || p.name} fill sizes="(min-width:1024px) 25vw, 50vw" className="object-contain p-4 transition group-hover:scale-105" />
        ) : (
          <div className="flex h-full items-center justify-center text-sm text-slate-400">Image coming soon</div>
        )}
      </div>
      <div className="flex flex-1 flex-col p-4">
        <p className="font-semibold leading-snug group-hover:text-brand">{p.name}</p>
        {p.sku && <p className="mt-1 text-xs text-slate-500">Item {p.sku}</p>}
        <p className="mt-auto pt-3 font-semibold text-brand">{formatPrice(p)}</p>
      </div>
    </Link>
  );
}

export function ProductGrid({ items }: { items: Product[] }) {
  if (!items.length) return <p className="text-slate-500">No products in this category yet.</p>;
  return (
    <div className="grid grid-cols-2 gap-4 md:grid-cols-3 lg:grid-cols-4">
      {items.map((p) => <ProductCard key={p.id} p={p} />)}
    </div>
  );
}
