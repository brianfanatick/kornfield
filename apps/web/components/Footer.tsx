import Link from "next/link";
import { site } from "@/lib/site";
import { Brand } from "@/components/Brand";

const col = "px-0 sm:px-6 [&+&]:sm:border-l [&+&]:sm:border-white/20";

export function Footer() {
  return (
    <footer className="mt-20 bg-brand-dark text-sm text-[#d6deeb]">
      <div className="mx-auto grid max-w-[1240px] gap-8 px-4 pt-9 pb-6 sm:grid-cols-2 sm:px-6 lg:grid-cols-[1.5fr_1fr_1.1fr_1.4fr]">
        <div className={`${col} sm:col-span-2 lg:col-span-1`}><Brand light size="sm" /></div>
        <div className={col}>
          <h4 className="mb-2.5 text-base font-bold text-white">Quick Links</h4>
          <ul className="grid gap-1.5">
            <li><Link href="/" className="hover:text-white hover:underline">Home</Link></li>
            <li><Link href="/about-us" className="hover:text-white hover:underline">About Us</Link></li>
            <li><Link href="/request-print-quote" className="hover:text-white hover:underline">Request a Quote</Link></li>
            <li><Link href="/contact-us" className="hover:text-white hover:underline">Contact Us</Link></li>
          </ul>
        </div>
        <div className={col}>
          <h4 className="mb-2.5 text-base font-bold text-white">Our Services</h4>
          <ul className="grid gap-1.5">
            <li><Link href="/signs" className="hover:text-white hover:underline">Signs &amp; Banners</Link></li>
            <li><Link href="/custom-design" className="hover:text-white hover:underline">T-Shirts &amp; Apparel</Link></li>
            <li><Link href="/shop" className="hover:text-white hover:underline">Printing</Link></li>
            <li><Link href="/awards" className="hover:text-white hover:underline">Awards &amp; Promotions</Link></li>
          </ul>
        </div>
        <div className={col}>
          <h4 className="mb-2.5 text-base font-bold text-white">Contact Us</h4>
          <ul className="grid gap-1.5">
            <li><a href={site.phoneHref} className="hover:text-white">{site.phone}</a></li>
            <li><a href={`mailto:${site.email}`} className="hover:text-white">{site.email}</a></li>
            <li><a href={site.mapUrl} className="hover:text-white">{site.address.street}<br />{site.address.city}, {site.address.region} {site.address.postalCode}</a></li>
          </ul>
        </div>
      </div>
      <div className="mx-auto flex max-w-[1240px] flex-wrap justify-between gap-2.5 border-t border-white/20 px-4 pt-3.5 pb-4.5 text-[13px] sm:px-6">
        <span>© {new Date().getFullYear()} {site.name}. All Rights Reserved.</span>
        <span className="flex gap-3">
          <Link href="/privacy-policy" className="hover:text-white">Privacy Policy</Link><span aria-hidden="true">|</span>
          <Link href="/conditions-of-sale" className="hover:text-white">Terms of Service</Link><span aria-hidden="true">|</span>
          <Link href="/refund_returns" className="hover:text-white">Refunds</Link>
        </span>
      </div>
    </footer>
  );
}
