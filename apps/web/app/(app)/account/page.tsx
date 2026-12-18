import { formatCents, jobStatusLabels, type JobStatus } from "@kornfield/shared";
import { requirePermission } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";

export default async function AccountHome() {
  await requirePermission("portal.view", "/account");
  const supabase = await supabaseServer();
  // Row-level security limits this to the user's own account.
  const { data: jobs } = await supabase.from("jobs").select("id, number, title, status, due_date, total_cents").order("number", { ascending: false });
  return (
    <>
      <h1 className="text-2xl font-bold">My orders</h1>
      <div className="mt-6 rounded-xl border border-slate-200 bg-white">
        {!jobs?.length ? <p className="p-5 text-slate-500">No orders yet.</p> : (
          <ul className="divide-y divide-slate-100 text-sm">
            {jobs.map((j) => (
              <li key={j.id} className="flex justify-between p-4"><span className="font-semibold">#{j.number} {j.title}</span><span>{jobStatusLabels[j.status as JobStatus]} · {formatCents(j.total_cents)}</span></li>
            ))}
          </ul>
        )}
      </div>
    </>
  );
}
