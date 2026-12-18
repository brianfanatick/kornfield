import type { Metadata, Viewport } from "next";
import { Source_Sans_3 } from "next/font/google";
import "./globals.css";
import { StagingBanner } from "@/components/StagingBanner";
import { site } from "@/lib/site";

const sans = Source_Sans_3({ subsets: ["latin"], display: "swap" });

export const metadata: Metadata = {
  metadataBase: new URL(site.url),
  title: { default: `${site.name} | Printing, Awards & Signs in Atlanta, GA`, template: `%s | ${site.name}` },
  description:
    "Kornfield Printing in Atlanta, GA: business cards, flyers, banners, signs, DTF transfers, custom t-shirts, awards and plaques with fast turnaround.",
  robots: site.isStaging ? { index: false, follow: false } : undefined,
  openGraph: { siteName: site.name, type: "website" },
  appleWebApp: { capable: true, title: "Kornfield", statusBarStyle: "default" },
  icons: { apple: "/icons/apple-touch-icon.png" },
};

export const viewport: Viewport = { themeColor: "#0083c0" };

const localBusiness = {
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  name: site.name,
  telephone: site.phone,
  email: site.email,
  url: site.url,
  image: site.logo,
  address: {
    "@type": "PostalAddress",
    streetAddress: site.address.street,
    addressLocality: site.address.city,
    addressRegion: site.address.region,
    postalCode: site.address.postalCode,
    addressCountry: site.address.country,
  },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" className={sans.className}>
      <body>
        <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(localBusiness) }} />
        <StagingBanner />
        {children}
      </body>
    </html>
  );
}
