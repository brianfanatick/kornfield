import Link from "next/link";
import Image from "next/image";
import { nav, site } from "@/lib/site";

export function Header() {
  return (
    <header className="border-b border-slate-200 bg-white">
      <div className="bg-ink text-sm text-white">
        <div className="container-k flex flex-wrap items-center justify-between gap-2 py-2">
          <span>Locally owned print shop in Atlanta, GA</span>
          <span className="flex gap-4">
            <a href={site.phoneHref} className="hover:text-gold">{site.phone}</a>
            <Link href="/request-print-quote" className="font-semibold text-gold hover:underline">Request a quote</Link>
            <Link href="/login" className="hover:text-gold">Sign in</Link>
          </span>
        </div>
      </div>
      <div className="container-k flex items-center justify-between gap-6 py-4">
        <Link href="/" className="flex items-center gap-3" aria-label={`${site.name} home`}>
          <Image src={site.logo} alt="" width={48} height={47} priority />
          <span className="text-xl font-bold tracking-tight">
            Kornfield <span className="text-brand">Printing</span>
          </span>
        </Link>
        <details className="relative lg:hidden">
          <summary className="cursor-pointer list-none rounded-md border border-slate-300 px-3 py-2 text-sm font-semibold">Menu</summary>
          <nav className="absolute right-0 z-20 mt-2 w-56 rounded-md border border-slate-200 bg-white p-2 shadow-lg">
            {nav.map((n) => (
              <Link key={n.href} href={n.href} className="block rounded px-3 py-2 hover:bg-slate-100">{n.label}</Link>
            ))}
          </nav>
        </details>
        <nav className="hidden gap-5 text-[15px] font-semibold lg:flex">
          {nav.map((n) => (
            <Link key={n.href} href={n.href} className="hover:text-brand">{n.label}</Link>
          ))}
        </nav>
      </div>
    </header>
  );
}
