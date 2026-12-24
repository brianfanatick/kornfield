import { About, DesignerBand, Hero, Popular, QuoteCta, Services, TrustStrip } from "@/components/home/Sections";

export default function Home() {
  return (
    <>
      <Hero />
      <Services />
      <TrustStrip />
      <About />
      <DesignerBand />
      <Popular />
      <QuoteCta />
    </>
  );
}
