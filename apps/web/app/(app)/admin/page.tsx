import { requirePermission } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";

export default async function AdminHome() {
  const user = await requirePermission("admin.view", "/admin");
  const supabase = await supabaseServer();
  const today = new Date().toISOString().slice(0, 10);
  const [open, dueToday, quotes] = await Promise.all([
    supabase.from("jobs").select("id", { count: "exact", head: true }).eq("stage", "order").neq("status", "completed"),
    supabase.from("jobs").select("id", { count: "exact", head: true }).eq("stage", "order").lte("due_date", today).neq("status", "completed"),
    supabase.from("jobs").select("id", { count: "exact", head: true }).eq("stage", "quote"),
  ]);
  const stats = [["Open orders", open.count], ["Due today or overdue", dueToday.count], ["Open quotes", quotes.count]] as const;
  return (
    <>
      <h1 className="text-2xl font-bold">Hello, {user.fullName.split(" ")[0]}</h1>
      <div className="mt-6 grid gap-4 sm:grid-cols-3">
        {stats.map(([label, n]) => (
          <div key={label} className="rounded-xl border border-slate-200 bg-white p-5"><p className="text-sm text-slate-500">{label}</p><p className="mt-1 text-2xl font-bold">{n ?? 0}</p></div>
        ))}
      </div>
    </>
  );
}
