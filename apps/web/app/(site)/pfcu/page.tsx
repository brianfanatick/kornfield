import { PageHeader } from "@/components/PageHeader";
import { ProductGrid } from "@/components/ProductCard";
import { getCategoryBySlug, getProducts } from "@/lib/catalog";

export const metadata = { title: "Platinum Federal Credit Union Store", robots: { index: false } };

export default function Pfcu() {
  const c = getCategoryBySlug("platinum-federal")!;
  return (
    <>
      <PageHeader title="Platinum Federal Credit Union store" intro="Branded apparel and gifts for Platinum FCU staff and members." />
      <div className="container-k py-10"><ProductGrid items={getProducts({ categoryId: c.id }).items} /></div>
    </>
  );
}
