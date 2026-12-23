import Link from "next/link";
import { requirePermission } from "@/lib/auth";
import { listStores } from "@/lib/stores";

export const metadata = { title: "Client stores" };

export default async function Stores() {
  await requirePermission("customers.view", "/admin/stores");
  const stores = await listStores();
  return (
    <>
      <h1 className="text-2xl font-bold">Client stores</h1>
      <p className="mt-1 text-sm text-slate-600">Private storefronts for premium clients. Members see only their own store.</p>
      <div className="mt-6 overflow-hidden rounded-xl border border-slate-200 bg-white">
        {!stores.length ? <p className="p-5 text-slate-500">No client stores yet. Run the catalog import to create the PFCU store.</p> : (
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-50 text-slate-500"><tr><th className="p-3">Store</th><th className="p-3">Auto-join email domains</th><th className="p-3">Status</th><th className="p-3" /></tr></thead>
            <tbody className="divide-y divide-slate-100">
              {stores.map((s) => (
                <tr key={s.id}>
                  <td className="p-3 font-semibold">{s.name}</td>
                  <td className="p-3">{s.email_domains?.length ? s.email_domains.join(", ") : <span className="text-slate-400">None (add members by hand)</span>}</td>
                  <td className="p-3">{s.active ? "Live" : "Off"}</td>
                  <td className="p-3 text-right"><Link href={`/store/${s.slug}`} className="text-brand-dark hover:underline">Open store</Link></td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
    </>
  );
}
