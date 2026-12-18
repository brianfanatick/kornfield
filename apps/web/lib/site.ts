export const site = {
  name: "Kornfield Printing",
  tagline: "Printing, awards, signs and custom apparel in Atlanta",
  url: process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000",
  isStaging: process.env.NEXT_PUBLIC_STAGING !== "false",
  phone: "+1 770-447-1106",
  phoneHref: "tel:+17704471106",
  email: "kornfieldprinting@gmail.com",
  address: {
    street: "2395 Pleasantdale Rd, Suite 8",
    city: "Atlanta",
    region: "GA",
    postalCode: "30340",
    country: "US",
  },
  mapUrl:
    "https://www.google.com/maps?q=2395+Pleasantdale+Rd+Suite+8+Atlanta,+GA+30340",
  logo: "/logo-badge.png",
};

export const nav = [
  { label: "Printed Products", href: "/shop" },
  { label: "DTF Transfers", href: "/dtf" },
  { label: "Custom Tees", href: "/custom-design" },
  { label: "Awards", href: "/awards" },
  { label: "Plaques", href: "/product-category/plaques" },
  { label: "Signs & Banners", href: "/signs" },
  { label: "Contact", href: "/contact-us" },
];
