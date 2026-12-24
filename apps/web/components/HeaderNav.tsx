"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import type { MenuItem } from "@/lib/menu";
import { serif } from "@/components/home/fonts";

const Chevron = ({ className = "" }: { className?: string }) => (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" strokeLinejoin="round" className={`h-3.5 w-3.5 transition-transform ${className}`} aria-hidden="true"><path d="m6 9 6 6 6-6" /></svg>
);
const Arrow = () => (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" className="h-4 w-4" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);

function isActive(pathname: string, item: MenuItem) {
  if (item.href === "/") return pathname === "/";
  if (pathname.startsWith(item.href)) return true;
  return !!item.groups?.some((g) => g.links.some((l) => l.href !== "/" && pathname.startsWith(l.href)));
}

type Contact = { phone: string; phoneHref: string; email: string };

/** Desktop nav with mega menus (from 1180px). */
export function DesktopNav({ menu }: { menu: MenuItem[] }) {
  const pathname = usePathname();
  const [open, setOpen] = useState<number | null>(null);
  const timer = useRef<ReturnType<typeof setTimeout> | null>(null);

  useEffect(() => setOpen(null), [pathname]);
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(null);
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, []);

  const enter = (i: number) => { if (timer.current) clearTimeout(timer.current); setOpen(i); };
  const leave = () => { timer.current = setTimeout(() => setOpen(null), 150); };

  return (
    <nav aria-label="Main" className="hidden items-center min-[1180px]:flex">
      <ul className="flex items-center gap-1">
        {menu.map((item, i) => {
          const active = isActive(pathname, item);
          const hasMenu = !!item.groups?.length;
          const shown = open === i;
          return (
            <li
              key={item.href}
              onMouseEnter={() => hasMenu && enter(i)}
              onMouseLeave={leave}
              onBlur={(e) => { if (!e.currentTarget.contains(e.relatedTarget as Node)) setOpen(null); }}
            >
              <div className={`flex items-center border-b-2 ${active || shown ? "border-gold" : "border-transparent"}`}>
                <Link href={item.href} aria-current={active ? "page" : undefined} className={`whitespace-nowrap py-2 pl-2.5 text-[15px] font-semibold text-brand transition-colors hover:text-gold-dark ${hasMenu ? "pr-0.5" : "pr-2.5"}`}>
                  {item.label}
                </Link>
                {hasMenu && (
                  <button
                    type="button"
                    aria-expanded={shown}
                    aria-label={`${item.label} menu`}
                    onClick={() => setOpen(shown ? null : i)}
                    className="grid h-8 w-6 place-items-center text-brand/70 hover:text-brand"
                  >
                    <Chevron className={shown ? "rotate-180" : ""} />
                  </button>
                )}
              </div>
              {hasMenu && shown && (
                <div className="absolute inset-x-0 top-full border-t-[3px] border-gold bg-white shadow-[0_18px_40px_-12px_rgba(13,43,90,0.25)]">
                  <div className="mx-auto grid max-w-[1240px] grid-cols-[1fr_280px] gap-10 px-6 py-8">
                    <div className="grid grid-cols-3 gap-8">
                      {item.groups!.map((g) => (
                        <div key={g.title}>
                          <p className="mb-3 border-b border-slate-200 pb-2 text-xs font-bold tracking-[2px] text-gold-dark uppercase">{g.title}</p>
                          <ul className="grid gap-1">
                            {g.links.map((l) => (
                              <li key={l.href}>
                                <Link href={l.href} className="-mx-2 block rounded px-2 py-1.5 text-[15px] text-ink transition-colors hover:bg-slate-50 hover:text-brand">{l.label}</Link>
                              </li>
                            ))}
                          </ul>
                        </div>
                      ))}
                    </div>
                    <div className="flex flex-col justify-between rounded-lg bg-brand p-6 text-white">
                      <div>
                        <p className={`${serif.className} text-lg font-bold`}>{item.label}</p>
                        <p className="mt-2 text-sm leading-relaxed text-[#d6deeb]">{item.blurb}</p>
                      </div>
                      <div className="mt-6 grid gap-2.5">
                        <Link href={item.href} className="inline-flex items-center gap-2 text-sm font-semibold text-gold hover:text-white">View all {item.label} <Arrow /></Link>
                        <Link href="/request-print-quote" className="btn-gold">Request a Quote</Link>
                      </div>
                    </div>
                  </div>
                </div>
              )}
            </li>
          );
        })}
      </ul>
      <Link href="/request-print-quote" className="btn-gold ml-4">Request a Quote</Link>
    </nav>
  );
}

/** Slide-in drawer below 1180px. */
export function MobileNav({ menu, contact, brand }: { menu: MenuItem[]; contact: Contact; brand: React.ReactNode }) {
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const [section, setSection] = useState<number | null>(null);

  useEffect(() => { setOpen(false); setSection(null); }, [pathname]);
  useEffect(() => {
    if (!open) return;
    const prev = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    window.addEventListener("keydown", onKey);
    return () => { document.body.style.overflow = prev; window.removeEventListener("keydown", onKey); };
  }, [open]);

  return (
    <div className="min-[1180px]:hidden">
      <button type="button" onClick={() => setOpen(true)} aria-label="Open menu" aria-expanded={open} className="grid h-11 w-11 place-items-center rounded-md text-brand hover:bg-slate-100">
        <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" aria-hidden="true"><path d="M3 6h18M3 12h18M3 18h18" /></svg>
      </button>

      <div className={`fixed inset-0 z-50 transition-[visibility] ${open ? "visible" : "invisible delay-300"}`} aria-hidden={!open}>
        <div onClick={() => setOpen(false)} className={`absolute inset-0 bg-brand-dark/60 transition-opacity duration-300 ${open ? "opacity-100" : "opacity-0"}`} />
        <aside
          role="dialog"
          aria-modal="true"
          aria-label="Menu"
          className={`absolute inset-y-0 right-0 flex w-[min(90vw,400px)] flex-col bg-white shadow-2xl transition-transform duration-300 ease-out ${open ? "translate-x-0" : "translate-x-full"}`}
        >
          <div className="flex items-center justify-between border-b border-slate-200 px-5 py-3">
            {brand}
            <button type="button" onClick={() => setOpen(false)} aria-label="Close menu" className="grid h-10 w-10 place-items-center rounded-md text-brand hover:bg-slate-100">
              <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6 6 18" /></svg>
            </button>
          </div>

          <nav aria-label="Main" className="flex-1 overflow-y-auto px-5 py-3">
            <ul className="divide-y divide-slate-200">
              {menu.map((item, i) => {
                const active = isActive(pathname, item);
                const hasMenu = !!item.groups?.length;
                const expanded = section === i;
                return (
                  <li key={item.href}>
                    <div className="flex items-center">
                      <Link href={item.href} className={`flex-1 py-3.5 text-base font-semibold ${active ? "text-gold-dark" : "text-brand"}`}>{item.label}</Link>
                      {hasMenu && (
                        <button type="button" onClick={() => setSection(expanded ? null : i)} aria-expanded={expanded} aria-label={`Show ${item.label}`} className="grid h-10 w-10 place-items-center rounded-md text-brand hover:bg-slate-100">
                          <Chevron className={`h-4 w-4 ${expanded ? "rotate-180" : ""}`} />
                        </button>
                      )}
                    </div>
                    {hasMenu && expanded && (
                      <div className="grid gap-4 pb-4 pl-3">
                        {item.groups!.map((g) => (
                          <div key={g.title}>
                            <p className="mb-1.5 text-[11px] font-bold tracking-[2px] text-gold-dark uppercase">{g.title}</p>
                            <ul className="grid gap-0.5 border-l-2 border-slate-200 pl-3">
                              {g.links.map((l) => (
                                <li key={l.href}><Link href={l.href} className="block py-1.5 text-[15px] text-ink hover:text-brand">{l.label}</Link></li>
                              ))}
                            </ul>
                          </div>
                        ))}
                      </div>
                    )}
                  </li>
                );
              })}
              <li><Link href="/account" className="block py-3.5 text-base font-semibold text-brand">My Account</Link></li>
            </ul>
          </nav>

          <div className="border-t border-slate-200 bg-slate-50 px-5 py-5">
            <Link href="/request-print-quote" className="btn-gold w-full">Request a Quote</Link>
            <div className="mt-4 grid gap-1 text-sm text-ink">
              <a href={contact.phoneHref} className="font-semibold text-brand">{contact.phone}</a>
              <a href={`mailto:${contact.email}`} className="text-slate-600">{contact.email}</a>
            </div>
          </div>
        </aside>
      </div>
    </div>
  );
}
