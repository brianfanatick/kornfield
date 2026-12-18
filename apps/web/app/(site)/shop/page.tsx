import { PageHeader } from "@/components/PageHeader";
import { CategoryTiles } from "@/components/CategoryTiles";
import { ProductGrid } from "@/components/ProductCard";
import { getPrintedCategories, getProducts } from "@/lib/catalog";

export const metadata = { title: "Printed Products", description: "Business cards, flyers, brochures, postcards, posters, labels and more, printed in Atlanta.", alternates: { canonical: "/shop" } };

export default function Shop() {
  const cats = getPrintedCategories();
  const items = cats.flatMap((c) => getProducts({ categoryId: c.id }).items);
  const unique = [...new Map(items.map((p) => [p.id, p])).values()];
  return (
    <>
      <PageHeader title="Printed products" intro="Everyday business printing with quick turnaround. Choose a product or send us your specs for a quote." />
      <div className="container-k py-10">
        <CategoryTiles items={cats} />
        <h2 className="mt-12 mb-6 text-2xl font-bold">Order online</h2>
        <ProductGrid items={unique} />
      </div>
    </>
  );
}
