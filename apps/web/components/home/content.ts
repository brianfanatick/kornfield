// Homepage content, from the design Brian approved (navy and gold concept, 2026-12-22).
// Service order follows Kornfield's priorities: signs, apparel, printing, awards.

export const navy = "#0d2b5a";

export const services = [
  { title: "Signs & Banners", text: "Indoor and outdoor signs, banners, yard signs, and window graphics.", href: "/signs", img: "/home/signs.jpg", icon: "sign" },
  { title: "T-Shirts & Apparel", text: "Custom t-shirts, DTF transfers, and branded apparel.", href: "/custom-design", img: "/home/apparel.jpg", icon: "shirt" },
  { title: "Printing", text: "Business cards, brochures, flyers, forms, and more.", href: "/shop", img: "/home/printing.jpg", icon: "layers" },
  { title: "Awards & Promotions", text: "Plaques, acrylic, glass, and crystal awards, plus promotional items.", href: "/awards", img: "/home/awards.jpg", icon: "trophy" },
] as const;

export const trust = [
  { title: "50+ Years of Experience", text: "Trusted printing solutions since 1972.", icon: "badge" },
  { title: "Personalized Service", text: "A team ready to bring your ideas to life.", icon: "people" },
  { title: "Quality You Can Count On", text: "Professional results, every time.", icon: "check" },
  { title: "All Work Done In-House", text: "Designed, printed, and finished in our own shop.", icon: "house" },
] as const;

export const popular = [
  { title: "Banners & Signs", href: "/product/vinyl-banners", img: "/home/banners.jpg" },
  { title: "T-Shirts & Apparel", href: "/design", img: "/home/tshirt.jpg" },
  { title: "Business Cards", href: "/product/business-cards", img: "/home/business-cards.jpg" },
  { title: "Brochures", href: "/product/brochures", img: "/home/brochures.jpg" },
  { title: "Flyers", href: "/product/flyers", img: "/home/flyers.jpg" },
  { title: "Awards & Plaques", href: "/product-category/plaques", img: "/home/plaques.jpg" },
] as const;
