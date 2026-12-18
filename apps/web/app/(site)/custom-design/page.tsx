import Link from "next/link";
import { PageHeader } from "@/components/PageHeader";
import { ProductGrid } from "@/components/ProductCard";
import { getProduct } from "@/lib/catalog";

export const metadata = { title: "Custom T-Shirts", description: "Custom printed t-shirts in Atlanta. Bring your own design or have Kornfield Printing design it for you.", alternates: { canonical: "/custom-design" } };

export default function CustomDesign() {
  const shirt = getProduct("custom-design");
  return (
    <>
      <PageHeader title="Custom t-shirts" intro="Make your own design online or let our team help. Great for teams, events, businesses and reunions." />
      <div className="container-k grid gap-10 py-10 md:grid-cols-2">
        <div className="prose-k">
          <h2>How it works</h2>
          <p>Pick a shirt style and color, add your artwork or text, and choose your quantities. Need help with the design? Our team will prepare a proof for your approval before anything is printed.</p>
          <p>Ordering for a group or a big event? Ask about bulk pricing.</p>
          <Link href="/request-print-quote?product=Custom%20T-shirts" className="btn-primary">Get a t-shirt quote</Link>
        </div>
        {shirt && <ProductGrid items={[shirt]} />}
      </div>
    </>
  );
}
