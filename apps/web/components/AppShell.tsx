import Link from "next/link";
import { can, isStaff, roleLabels } from "@kornfield/shared";
import type { SessionUser } from "@/lib/auth";

type NavItem = { href: string; label: string };

function navFor(u: SessionUser): NavItem[] {
  if (isStaff(u.role)) {
    const items: NavItem[] = [{ href: "/admin", label: "Dashboard" }];
    // Next screens land here as they are built: Jobs, Production board, Calendar...
    if (can(u.role, "customers.view")) items.push({ href: "/admin/stores", label: "Client stores" });
    return items;
  }
  if (u.role === "vendor") return [{ href: "/vendor", label: "Purchase orders" }];
  const items: NavItem[] = [{ href: "/account", label: "My orders" }];
  if (u.store) items.push({ href: `/store/${u.store.slug}`, label: `${u.store.name} store` });
  items.push({ href: "/account/profile", label: "Profile" }, { href: "/shop", label: "Shop" });
  return items;
}

export function AppShell({ user, children }: { user: SessionUser; children: React.ReactNode }) {
  return (
    <div className="flex min-h-screen flex-col md:flex-row">
      <aside className="bg-ink text-slate-200 md:w-60 md:shrink-0">
        <div className="p-5">
          <Link href="/" className="text-lg font-bold text-white">Kornfield <span className="text-gold">Printing</span></Link>
        </div>
        <nav className="flex gap-1 overflow-x-auto px-3 pb-3 md:flex-col">
          {navFor(user).map((n) => <Link key={n.label} href={n.href} className="whitespace-nowrap rounded-md px-3 py-2 text-sm hover:bg-white/10">{n.label}</Link>)}
        </nav>
        <div className="border-t border-white/10 p-5 text-xs">
          <p className="font-semibold text-white">{user.fullName}</p>
          <p className="text-slate-400">{roleLabels[user.role]}</p>
          <form action="/auth/signout" method="post" className="mt-3"><button className="text-gold hover:underline">Sign out</button></form>
        </div>
      </aside>
      <main className="min-w-0 flex-1 bg-slate-50 p-5 md:p-8">{children}</main>
    </div>
  );
}
