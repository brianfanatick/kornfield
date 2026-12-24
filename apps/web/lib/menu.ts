import { categoryPath, getCategoryBySlug, getProducts } from "@/lib/catalog";

export type MenuLink = { label: string; href: string };
export type MenuGroup = { title: string; links: MenuLink[] };
export type MenuItem = {
  label: string;
  href: string;
  blurb?: string;
  groups?: MenuGroup[];
};

/** label + catalog slug; resolved to a URL at build time. */
type Src = [label: string, slugOrHref: string];

const MENU: { label: string; href: string; blurb?: string; groups?: { title: string; links: Src[] }[] }[] = [
  { label: "Home", href: "/" },
  {
    label: "Signs & Banners",
    href: "/signs",
    blurb: "Indoor and outdoor signs, banners and displays, printed in-house.",
    groups: [
      { title: "Banners", links: [["Vinyl Banners", "vinyl-banners"], ["Mesh Banners", "mesh-banners"], ["Fabric Banners", "fabric-banners"], ["Step & Repeat", "step-repeat-banner"], ["Retractable Banners", "retractable-banner-standard"], ["Feather Flags", "feather-flag-banners"]] },
      { title: "Signs", links: [["Yard Signs", "yard-signs-signs"], ["A-Frame Signs", "a-frame-signs"], ["Aluminum Signs", "aluminum-signs"], ["Acrylic Signs", "acrylic-signs"], ["Foam Board Signs", "foam-board-signs"], ["Metal Prints", "metal-prints"]] },
      { title: "Decals & Displays", links: [["Window Clings", "clear-window-clings"], ["Floor Decals", "floor-decals"], ["Vehicle Decals", "perforated-vehicle-decals"], ["Car & Truck Magnets", "car-truck-magnets"], ["Pop Up Displays", "pop-up-displays"], ["Table Covers", "table-covers"]] },
    ],
  },
  {
    label: "T-Shirts & Apparel",
    href: "/custom-design",
    blurb: "Custom shirts, polos and hoodies for teams, events and businesses.",
    groups: [
      { title: "Apparel", links: [["Custom Shirts", "/custom-design"], ["Design Your Shirt in 3D", "/design"]] },
      { title: "Transfers", links: [["DTF Transfers", "/dtf"], ["Ready-made DTF Transfers", "store-dtf-transfers"]] },
    ],
  },
  {
    label: "Printing",
    href: "/shop",
    blurb: "Business cards, marketing pieces and stationery with fast turnaround.",
    groups: [
      { title: "Marketing", links: [["Business Cards", "business-cards"], ["Flyers", "flyers"], ["Brochures", "brochures"], ["Postcards", "postcards"], ["Rack Cards", "rackcards"], ["Door Hangers", "door-hangers"], ["Posters", "posters"]] },
      { title: "Business Stationery", links: [["Letterhead", "letterhead"], ["Envelopes", "envelopes"], ["Carbonless Forms", "carbonless-forms"], ["Pocket Folders", "pocket-folders"], ["Menus", "menus"]] },
      { title: "Labels & Stickers", links: [["Labels", "labels"], ["Bumper Stickers", "bumper-stickers"], ["Magnets", "magnets"]] },
    ],
  },
  {
    label: "Awards & Promotions",
    href: "/awards",
    blurb: "Engraved awards, plaques and gifts for every occasion.",
    groups: [
      { title: "Awards", links: [["Crystal Awards", "crystal"], ["Glass Awards", "glass"], ["Acrylic Awards", "acrylic"], ["Art Glass Sculptures", "art-glass-sculptures"], ["Star Sculptures", "star-sculptures"], ["Cup Awards", "cup-awards"]] },
      { title: "Plaques", links: [["Wood Plaques", "wood-plaques"], ["Leatherette Plaques", "leatherette-plaques"], ["Perpetual Plaques", "perpetual-plaques"]] },
      { title: "Gifts", links: [["Clocks", "clocks"], ["Gavels & Gavel Sets", "gavels-gavel-sets"], ["Eagle Sculptures", "gavels-eagle-sculptures"], ["Promotional Magnets", "promotional-magnets"]] },
    ],
  },
  { label: "About Us", href: "/about-us" },
];

/** A category with one product links straight to that product. Unknown slugs are dropped. */
function resolve([label, ref]: Src): MenuLink | null {
  if (ref.startsWith("/")) return { label, href: ref };
  const c = getCategoryBySlug(ref);
  if (!c || c.count === 0) return null;
  if (c.count === 1) {
    const [p] = getProducts({ categoryId: c.id, limit: 1 }).items;
    if (p) return { label, href: `/product/${p.slug}` };
  }
  return { label, href: categoryPath(c) };
}

export function getMenu(): MenuItem[] {
  return MENU.map((m) => ({
    label: m.label,
    href: m.href,
    blurb: m.blurb,
    groups: m.groups?.map((g) => ({ title: g.title, links: g.links.map(resolve).filter((l): l is MenuLink => !!l) })).filter((g) => g.links.length),
  }));
}
