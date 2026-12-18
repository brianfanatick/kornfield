import { PageHeader } from "@/components/PageHeader";
import { site } from "@/lib/site";
import Link from "next/link";

export const metadata = { title: "Contact Us", description: "Visit, call or email Kornfield Printing at 2395 Pleasantdale Rd, Suite 8, Atlanta, GA 30340.", alternates: { canonical: "/contact-us" } };

const faqs = [
  ["What are your store hours?", "Hours can vary by day, so please call before visiting. We are happy to confirm availability and help with your printing needs."],
  ["What delivery options do you offer?", "Local pickup and delivery, depending on the order type, size and location. For large or custom orders, contact us to confirm the best option."],
  ["What payment methods do you accept?", "We accept major payment methods. Options can vary for online, in-store and custom-quote orders."],
  ["What is your return policy?", "Most products are custom printed, so returns are limited once artwork is approved and production starts. If something is wrong with your order, contact us and we will make it right."],
  ["Do you offer bulk pricing?", "Yes. Larger quantities often qualify for better pricing depending on the product, design and production requirements."],
];

export default function Contact() {
  return (
    <>
      <PageHeader title="Contact us" intro="Questions, quotes or a rush job? We are here to help." />
      <div className="container-k grid gap-12 py-10 md:grid-cols-2">
        <div className="space-y-4">
          <p><strong>Address</strong><br />{site.address.street}<br />{site.address.city}, {site.address.region} {site.address.postalCode}<br /><a href={site.mapUrl} className="text-brand" target="_blank" rel="noopener noreferrer">Open in Google Maps</a></p>
          <p><strong>Phone</strong><br /><a href={site.phoneHref} className="text-brand">{site.phone}</a></p>
          <p><strong>Email</strong><br /><a href={`mailto:${site.email}`} className="text-brand">{site.email}</a></p>
          <Link href="/request-print-quote" className="btn-primary">Request a quote</Link>
        </div>
        <div>
          <h2 className="mb-4 text-2xl font-bold">Frequently asked questions</h2>
          {faqs.map(([q, a]) => (
            <details key={q} className="border-b border-slate-200 py-3">
              <summary className="cursor-pointer font-semibold">{q}</summary>
              <p className="mt-2 text-slate-700">{a}</p>
            </details>
          ))}
        </div>
      </div>
    </>
  );
}
