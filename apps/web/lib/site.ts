export const site = {
  name: "Kornfield Printing",
  tagline: "Printing, awards, signs and custom apparel in Atlanta",
  url: process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000",
  isStaging: process.env.NEXT_PUBLIC_STAGING !== "false",
  phone: "(770) 447-1106",
  phoneHref: "tel:+17704471106",
  email: "info@kornfieldonline.com",
  address: {
    street: "2395 Pleasantdale Rd, Suite 8",
    city: "Atlanta",
    region: "GA",
    postalCode: "30340",
    country: "US",
  },
  mapUrl:
    "https://www.google.com/maps?q=2395+Pleasantdale+Rd+Suite+8+Atlanta,+GA+30340",
  logo: "/logo-mark.png",
};

export const nav = [
  { label: "Home", href: "/" },
  { label: "Signs & Banners", href: "/signs" },
  { label: "T-Shirts & Apparel", href: "/custom-design" },
  { label: "Printing", href: "/shop" },
  { label: "Awards & Promotions", href: "/awards" },
  { label: "About Us", href: "/about-us" },
];
