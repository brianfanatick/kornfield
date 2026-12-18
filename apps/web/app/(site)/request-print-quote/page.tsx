import { PageHeader } from "@/components/PageHeader";
import { QuoteForm } from "./QuoteForm";
import { site } from "@/lib/site";

export const metadata = { title: "Request a Print Quote", description: "Tell us what you need printed and Kornfield Printing will send you a price, usually within one business day.", alternates: { canonical: "/request-print-quote" } };

export default async function Page({ searchParams }: { searchParams: Promise<{ product?: string }> }) {
  const { product } = await searchParams;
  return (
    <>
      <PageHeader title="Request a print quote" intro="Tell us about your project. We usually reply within one business day." />
      <div className="container-k grid gap-12 py-10 lg:grid-cols-[2fr_1fr]">
        <QuoteForm product={product} />
        <aside className="rounded-xl bg-slate-50 p-6 text-sm">
          <p className="font-semibold">Prefer to talk?</p>
          <p className="mt-1">Call <a href={site.phoneHref} className="text-brand">{site.phone}</a> or email <a href={`mailto:${site.email}`} className="text-brand">{site.email}</a>.</p>
          <p className="mt-4 font-semibold">Have artwork ready?</p>
          <p className="mt-1">Mention it in the details and we will send you a secure upload link with your quote.</p>
        </aside>
      </div>
    </>
  );
}
