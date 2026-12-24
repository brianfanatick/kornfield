import Link from "next/link";
import { site } from "@/lib/site";
import { getMenu } from "@/lib/menu";
import { Brand } from "@/components/Brand";
import { DesktopNav, MobileNav } from "@/components/HeaderNav";

const Phone = () => <svg viewBox="0 0 24 24" fill="currentColor" className="h-4 w-4 text-gold" aria-hidden="true"><path d="M6.6 10.8a15.1 15.1 0 0 0 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1A17 17 0 0 1 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1z" /></svg>;
const Mail = () => <svg viewBox="0 0 24 24" fill="currentColor" className="h-4 w-4 text-gold" aria-hidden="true"><path d="M20 4H4a2 2 0 0 0-2 2v12c0 1.1.9 2 2 2h16a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2zm0 4-8 5-8-5V6l8 5 8-5z" /></svg>;
const User = () => <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-[18px] w-[18px]" aria-hidden="true"><circle cx="12" cy="8" r="4" /><path d="M4 21c0-4 4-6 8-6s8 2 8 6" /></svg>;

export function Header() {
  const menu = getMenu();
  return (
    <header className="sticky top-0 z-40 border-b border-slate-200 bg-white">
      <div className="mx-auto flex max-w-[1240px] items-center gap-6 px-4 py-2.5 sm:px-6">
        <Link href="/" aria-label={`${site.name} home`} className="flex-none"><Brand /></Link>

        <div className="flex flex-1 flex-col items-end gap-1.5">
          {/* utility row (desktop) */}
          <div className="hidden items-center gap-5 text-[13px] text-slate-600 min-[1180px]:flex">
            <a href={site.phoneHref} className="inline-flex items-center gap-1.5 hover:text-brand"><Phone />{site.phone}</a>
            <a href={`mailto:${site.email}`} className="inline-flex items-center gap-1.5 hover:text-brand"><Mail />{site.email}</a>
            <Link href="/account" className="inline-flex items-center gap-1.5 font-semibold text-brand hover:text-gold-dark"><User />My Account</Link>
          </div>
          <DesktopNav menu={menu} />

          {/* compact bar (tablet and phone) */}
          <div className="flex items-center gap-2 min-[1180px]:hidden">
            <a href={site.phoneHref} className="hidden items-center gap-2 rounded-md px-3 py-2 text-sm font-semibold text-brand hover:bg-slate-100 md:inline-flex"><Phone />{site.phone}</a>
            <Link href="/request-print-quote" className="btn-gold hidden sm:inline-flex">Request a Quote</Link>
            <Link href="/account" aria-label="My Account" className="grid h-11 w-11 place-items-center rounded-md text-brand hover:bg-slate-100"><User /></Link>
            <MobileNav menu={menu} contact={{ phone: site.phone, phoneHref: site.phoneHref, email: site.email }} brand={<Brand size="sm" />} />
          </div>
        </div>
      </div>
    </header>
  );
}
