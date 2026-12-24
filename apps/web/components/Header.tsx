import Link from "next/link";
import { nav, site } from "@/lib/site";
import { Brand } from "@/components/Brand";

const Phone = () => <svg viewBox="0 0 24 24" fill="currentColor" className="h-4 w-4 text-brand" aria-hidden="true"><path d="M6.6 10.8a15.1 15.1 0 0 0 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1A17 17 0 0 1 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1z" /></svg>;
const Mail = () => <svg viewBox="0 0 24 24" fill="currentColor" className="h-4 w-4 text-brand" aria-hidden="true"><path d="M20 4H4a2 2 0 0 0-2 2v12c0 1.1.9 2 2 2h16a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2zm0 4-8 5-8-5V6l8 5 8-5z" /></svg>;
const User = () => <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-4 w-4 text-brand" aria-hidden="true"><circle cx="12" cy="8" r="4" /><path d="M4 21c0-4 4-6 8-6s8 2 8 6" /></svg>;

export function Header() {
  return (
    <header className="sticky top-0 z-30 border-b border-slate-200 bg-white">
      <div className="mx-auto flex max-w-[1240px] items-center gap-5 px-4 py-2.5 sm:px-6">
        <Link href="/" aria-label={`${site.name} home`} className="flex-none"><Brand /></Link>
        <div className="flex flex-1 flex-col items-end gap-2">
          <div className="flex items-center gap-5 text-sm">
            <a href={site.phoneHref} className="hidden items-center gap-1.5 sm:inline-flex"><Phone /><span className="hidden xl:inline">{site.phone}</span></a>
            <a href={`mailto:${site.email}`} className="hidden items-center gap-1.5 sm:inline-flex"><Mail /><span className="hidden xl:inline">{site.email}</span></a>
            <Link href="/account" className="inline-flex items-center gap-1.5"><User /><span className="hidden xl:inline">My Account</span></Link>
            <details className="relative xl:hidden">
              <summary className="grid h-11 w-11 cursor-pointer list-none place-items-center text-brand" aria-label="Open menu">
                <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" strokeWidth="2.2" aria-hidden="true"><path d="M3 6h18M3 12h18M3 18h18" /></svg>
              </summary>
              <nav className="absolute right-0 z-20 mt-2 flex w-64 flex-col rounded-md border border-slate-200 bg-white p-2 shadow-lg">
                {nav.map((n) => <Link key={n.href} href={n.href} className="rounded px-3 py-2 font-semibold text-brand hover:bg-slate-100">{n.label}</Link>)}
                <Link href="/request-print-quote" className="btn-gold mt-2">Request a Quote</Link>
              </nav>
            </details>
          </div>
          <nav className="hidden items-center gap-1.5 xl:flex">
            {nav.map((n) => (
              <Link key={n.href} href={n.href} className="whitespace-nowrap border-b-2 border-transparent px-2.5 py-2 text-[15px] font-semibold text-brand hover:border-gold">{n.label}</Link>
            ))}
            <Link href="/request-print-quote" className="btn-gold ml-2.5">Request a Quote</Link>
          </nav>
        </div>
      </div>
    </header>
  );
}
