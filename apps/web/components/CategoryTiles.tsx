import Link from "next/link";
import { categoryPath, type Category } from "@/lib/catalog";

export function CategoryTiles({ items }: { items: Category[] }) {
  return (
    <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-4">
      {items.map((c) => (
        <Link key={c.id} href={categoryPath(c)} className="rounded-lg border border-slate-200 px-4 py-3 font-semibold hover:border-brand hover:text-brand">
          {c.name}
          {c.count > 1 && <span className="ml-2 text-xs font-normal text-slate-500">{c.count} items</span>}
        </Link>
      ))}
    </div>
  );
}
