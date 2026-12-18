import Link from "next/link";

export function PageHeader({ title, intro, crumbs = [] }: { title: string; intro?: string; crumbs?: { label: string; href: string }[] }) {
  return (
    <div className="bg-gold-light/60 py-10">
      <div className="container-k">
        {crumbs.length > 0 && (
          <nav aria-label="Breadcrumb" className="mb-2 text-sm text-slate-600">
            <Link href="/" className="hover:text-brand">Home</Link>
            {crumbs.map((c) => (
              <span key={c.href}> / <Link href={c.href} className="hover:text-brand">{c.label}</Link></span>
            ))}
          </nav>
        )}
        <h1 className="text-3xl font-bold sm:text-4xl">{title}</h1>
        {intro && <p className="mt-3 max-w-2xl text-lg text-slate-700">{intro}</p>}
      </div>
    </div>
  );
}
