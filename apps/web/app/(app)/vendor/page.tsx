import { requirePermission } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";

export default async function VendorHome() {
  await requirePermission("vendor.view", "/vendor");
  const supabase = await supabaseServer();
  // Row-level security limits this to purchase orders addressed to this vendor.
  const { data: pos } = await supabase.from("purchase_orders").select("id, number, status, expected_date").order("number", { ascending: false });
  return (
    <>
      <h1 className="text-2xl font-bold">Purchase orders</h1>
      <ul className="mt-6 divide-y divide-slate-100 rounded-xl border border-slate-200 bg-white text-sm">
        {!pos?.length && <li className="p-5 text-slate-500">No purchase orders yet.</li>}
        {pos?.map((p) => <li key={p.id} className="flex justify-between p-4"><span>PO #{p.number}</span><span className="capitalize">{p.status}</span></li>)}
      </ul>
    </>
  );
}
