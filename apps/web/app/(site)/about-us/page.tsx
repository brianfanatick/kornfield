import { PageHeader } from "@/components/PageHeader";
import { OwnerNote } from "@/components/OwnerNote";

export const metadata = { title: "About Us", alternates: { canonical: "/about-us" } };

export default function About() {
  return (
    <>
      <PageHeader title="About Kornfield Printing" />
      <div className="container-k prose-k max-w-3xl py-10">
        <OwnerNote>The live About page is still template placeholder text. This draft needs your story: when you started, who runs the shop, and what you are proud of. Team photos would help too.</OwnerNote>
        <p>Kornfield Printing is a locally owned print shop in Atlanta, Georgia. We produce business printing, large format signs and banners, DTF transfers, custom apparel, and engraved awards and plaques under one roof.</p>
        <p>Because everything is made in house, we can keep turnaround times short and work directly with you on artwork, materials and budget to get a result you are proud to hand out, hang up or present.</p>
      </div>
    </>
  );
}
