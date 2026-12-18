import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { PageHeader } from "@/components/PageHeader";
import { ProductGrid } from "@/components/ProductCard";
import { CategoryTiles } from "@/components/CategoryTiles";
import { categoryPath, getCategories, getCategoryById, getCategoryBySlug, getChildren, getProducts } from "@/lib/catalog";

type Props = { params: Promise<{ path: string[] }> };

export function generateStaticParams() {
  return getCategories().map((c) => ({ path: categoryPath(c).split("/").slice(2) }));
}

function resolve(path: string[]) {
  const c = getCategoryBySlug(path[path.length - 1]);
  return c && categoryPath(c) === `/product-category/${path.join("/")}` ? c : undefined;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const c = resolve((await params).path);
  if (!c) return {};
  return { title: c.name, description: `Shop ${c.name.toLowerCase()} from Kornfield Printing in Atlanta, GA.`, alternates: { canonical: categoryPath(c) } };
}

export default async function CategoryPage({ params }: Props) {
  const c = resolve((await params).path);
  if (!c) notFound();
  const parent = c.parent ? getCategoryById(c.parent) : undefined;
  const children = getChildren(c.id);
  const { items, total } = getProducts({ categoryId: c.id });
  return (
    <>
      <PageHeader title={c.name} crumbs={parent ? [{ label: parent.name, href: categoryPath(parent) }] : []} intro={`${c.count} products in the full catalog.`} />
      <div className="container-k py-10">
        {children.length > 0 && <div className="mb-10"><CategoryTiles items={children} /></div>}
        <ProductGrid items={items} />
        {total < c.count && (
          <p className="mt-6 text-sm text-slate-500">Showing {total} of {c.count}. Run <code>npm run import:woo</code> to load the full live catalog.</p>
        )}
      </div>
    </>
  );
}
