import { PageHeader } from "@/components/PageHeader";
import { CategoryTiles } from "@/components/CategoryTiles";
import { ProductGrid } from "@/components/ProductCard";
import { getCategoryBySlug, getChildren, getProducts } from "@/lib/catalog";

export function CategoryLanding({ slug, intro }: { slug: string; intro: string }) {
  const c = getCategoryBySlug(slug)!;
  return (
    <>
      <PageHeader title={c.name} intro={intro} />
      <div className="container-k py-10">
        <CategoryTiles items={getChildren(c.id)} />
        <h2 className="mt-12 mb-6 text-2xl font-bold">Featured</h2>
        <ProductGrid items={getProducts({ categoryId: c.id, limit: 12 }).items} />
      </div>
    </>
  );
}
