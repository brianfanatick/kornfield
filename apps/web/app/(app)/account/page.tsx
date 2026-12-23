import { formatCents, jobStatusLabels, type JobStatus } from "@kornfield/shared";
import Link from "next/link";
import { requirePermission } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";

export default async function AccountHome() {
  const user = await requirePermission("portal.view", "/account");
  const supabase = await supabaseServer();
  // Row-level security limits this to the user's own account.
  const { data: jobs } = await supabase.from("jobs").select("id, number, title, status, due_date, total_cents").order("number", { ascending: false });
  return (
    <>
      {user.store && (
        <Link href={`/store/${user.store.slug}`} className="mb-6 flex items-center justify-between rounded-xl bg-brand p-5 text-white hover:bg-brand-dark">
          <span><span className="block text-xs uppercase tracking-wider opacity-80">Your company store</span><span className="text-lg font-bold">{user.store.name}</span></span>
          <span aria-hidden>→</span>
        </Link>
      )}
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
