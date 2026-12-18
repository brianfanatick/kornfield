import { PageHeader } from "@/components/PageHeader";
import { OwnerNote } from "@/components/OwnerNote";

export const metadata = { title: "Privacy Policy", alternates: { canonical: "/privacy-policy" } };

export default function Page() {
  return (
    <>
      <PageHeader title="Privacy Policy" />
      <div className="container-k prose-k max-w-3xl py-10">
        <OwnerNote>The live privacy policy should be reviewed and carried over here before launch.</OwnerNote>
        <p>We collect only the information needed to quote, produce and deliver your order, such as your name, contact details, shipping address and artwork. We do not sell your information. Payments are handled by our payment processor and card details are never stored on this site.</p>
      </div>
    </>
  );
}
