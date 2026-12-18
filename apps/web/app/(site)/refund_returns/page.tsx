import { PageHeader } from "@/components/PageHeader";
import { OwnerNote } from "@/components/OwnerNote";

export const metadata = { title: "Refunds and Returns", alternates: { canonical: "/refund_returns" } };

export default function Page() {
  return (
    <>
      <PageHeader title="Refunds and Returns" />
      <div className="container-k prose-k max-w-3xl py-10">
        <OwnerNote>The live refund page is the default WooCommerce sample (it mentions food and flowers). It should be replaced with a custom-printing return policy.</OwnerNote>
        <p>Because most of our products are custom printed for you, orders can only be changed or cancelled before artwork is approved and production starts. If there is a problem with your order, contact us and we will work with you to make it right.</p>
      </div>
    </>
  );
}
