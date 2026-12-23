import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getSessionUser } from "@/lib/auth";
import { formatPrice } from "@/lib/catalog";
import { getStore } from "@/lib/stores";

export const metadata = { title: "Client store", robots: { index: false, follow: false } };

export default async function StorePage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  await getSessionUser(); // the (app) layout already sent signed-out visitors to /login
  const data = await getStore(slug);
  if (!data) notFound(); // not a member of this store, or no such store
  const { store, products } = data;
  const color = store.brandColor ?? "#0083c0";
  return (
    <>
      <header className="overflow-hidden rounded-2xl text-white" style={{ background: color }}>
        <div className="flex flex-wrap items-center gap-5 p-6 md:p-8">
          {store.logoUrl && <Image src={store.logoUrl} alt="" width={72} height={72} className="rounded-xl bg-white p-2" />}
          <div>
            <p className="text-xs font-semibold uppercase tracking-wider opacity-80">Company store</p>
            <h1 className="text-2xl font-bold md:text-3xl">{store.name}</h1>
            {store.tagline && <p className="mt-1 opacity-90">{store.tagline}</p>}
          </div>
        </div>
        {store.welcome && <p className="bg-black/15 px-6 py-3 text-sm md:px-8">{store.welcome}</p>}
      </header>
      {products.length === 0 ? (
        <p className="mt-8 rounded-xl border border-slate-200 bg-white p-6 text-slate-600">No products in this store yet.</p>
      ) : (
        <div className="mt-8 grid grid-cols-2 gap-4 md:grid-cols-3 xl:grid-cols-4">
          {products.map((p) => (
            <Link key={p.id} href={`/store/${store.slug}/${p.slug}`} className="group flex flex-col overflow-hidden rounded-xl border border-slate-200 bg-white transition hover:shadow-md">
              <div className="relative aspect-square bg-slate-50">
                {p.images[0] && <Image src={p.images[0].src} alt={p.images[0].alt || p.name} fill sizes="(min-width:1280px) 20vw, (min-width:768px) 30vw, 50vw" className="object-contain p-4 transition group-hover:scale-105" />}
              </div>
              <div className="flex flex-1 flex-col p-4">
                <p className="font-semibold leading-snug group-hover:text-brand-dark">{p.name}</p>
                <p className="mt-auto pt-3 font-semibold" style={{ color }}>{formatPrice(p)}</p>
              </div>
            </Link>
          ))}
        </div>
      )}
    </>
  );
}
