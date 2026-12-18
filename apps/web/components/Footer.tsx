import Link from "next/link";
import { site } from "@/lib/site";

export function Footer() {
  return (
    <footer className="mt-20 bg-ink text-slate-300">
      <div className="container-k grid gap-10 py-12 sm:grid-cols-3">
        <div>
          <p className="text-lg font-bold text-white">{site.name}</p>
          <p className="mt-2 text-sm">{site.tagline}</p>
        </div>
        <div className="text-sm">
          <p className="mb-2 font-semibold text-white">Visit or call</p>
          <p>{site.address.street}<br />{site.address.city}, {site.address.region} {site.address.postalCode}</p>
          <p className="mt-2"><a href={site.phoneHref} className="hover:text-gold">{site.phone}</a></p>
          <p><a href={`mailto:${site.email}`} className="hover:text-gold">{site.email}</a></p>
        </div>
        <div className="text-sm">
          <p className="mb-2 font-semibold text-white">Information</p>
          <ul className="space-y-1">
            <li><Link href="/about-us" className="hover:text-gold">About us</Link></li>
            <li><Link href="/request-print-quote" className="hover:text-gold">Request a print quote</Link></li>
            <li><Link href="/privacy-policy" className="hover:text-gold">Privacy policy</Link></li>
            <li><Link href="/conditions-of-sale" className="hover:text-gold">Conditions of sale</Link></li>
            <li><Link href="/refund_returns" className="hover:text-gold">Refunds and returns</Link></li>
          </ul>
        </div>
      </div>
      <div className="border-t border-white/10 py-4 text-center text-xs">© {new Date().getFullYear()} {site.name}</div>
    </footer>
  );
}
