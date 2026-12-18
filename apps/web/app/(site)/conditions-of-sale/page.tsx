import { PageHeader } from "@/components/PageHeader";
import { OwnerNote } from "@/components/OwnerNote";

export const metadata = { title: "Conditions of Sale", alternates: { canonical: "/conditions-of-sale" } };

export default function Page() {
  return (
    <>
      <PageHeader title="Conditions of Sale" />
      <div className="container-k prose-k max-w-3xl py-10">
        <OwnerNote>The live Conditions of Sale page only says 'Lorem ipsum dolor sit amet'. Real terms (proof approval, turnaround, payment, liability) are needed before launch.</OwnerNote>
        <p>Because most of our products are custom printed for you, orders can only be changed or cancelled before artwork is approved and production starts. If there is a problem with your order, contact us and we will work with you to make it right.</p>
      </div>
    </>
  );
}
