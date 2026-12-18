import { CategoryLanding } from "@/components/CategoryLanding";
export const metadata = { title: "Signs & Banners", description: "Vinyl banners, yard signs, window graphics, flags, magnets and trade show displays from Kornfield Printing in Atlanta.", alternates: { canonical: "/signs" } };
export default function Page() {
  return <CategoryLanding slug="signs" intro="Large format printing with fast turnaround: banners, signs, window graphics, flags and displays." />;
}
