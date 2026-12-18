import { CategoryLanding } from "@/components/CategoryLanding";
export const metadata = { title: "Awards & Trophies", description: "Crystal, glass and acrylic awards, clocks, gavels and sculptures, engraved in Atlanta by Kornfield Printing.", alternates: { canonical: "/awards" } };
export default function Page() {
  return <CategoryLanding slug="awards" intro="Crystal, glass, acrylic, clocks, gavels and sculptures, engraved in house for teams, companies and events." />;
}
