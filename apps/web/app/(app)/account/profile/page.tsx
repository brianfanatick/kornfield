import { requirePermission } from "@/lib/auth";
import { supabaseServer } from "@/lib/supabase/server";
import { ProfileForm } from "./ProfileForm";

export const metadata = { title: "Profile" };

const termsLabel: Record<string, string> = { prepay: "Pay when ordering", net15: "Net 15", net30: "Net 30" };

export default async function Profile() {
  const user = await requirePermission("portal.view", "/account/profile");
  const supabase = await supabaseServer();
  const { data: account } = user.accountId
    ? await supabase.from("accounts").select("name, kind, terms, phone, sms_opt_in, is_member").eq("id", user.accountId).maybeSingle()
    : { data: null };
  return (
    <div className="max-w-xl space-y-6">
      <h1 className="text-2xl font-bold">Profile</h1>
      <section className="rounded-xl border border-slate-200 bg-white p-5">
        <p className="text-sm text-slate-500">Signed in as</p>
        <p className="font-semibold">{user.email}</p>
        <div className="mt-5"><ProfileForm fullName={user.fullName} phone={account?.phone ?? ""} smsOptIn={!!account?.sms_opt_in} ownAccount={user.role === "customer"} /></div>
      </section>
      <section className="rounded-xl border border-slate-200 bg-white p-5 text-sm">
        <h2 className="font-bold">Account</h2>
        {!account ? <p className="mt-2 text-slate-600">Your account is being set up. Confirm your email, or call us if this doesn't change.</p> : (
          <dl className="mt-3 grid grid-cols-2 gap-y-2">
            <dt className="text-slate-500">Name</dt><dd>{account.name}</dd>
            <dt className="text-slate-500">Payment</dt><dd>{termsLabel[account.terms] ?? account.terms}</dd>
            {user.store && <><dt className="text-slate-500">Company store</dt><dd>{user.store.name}</dd></>}
          </dl>
        )}
      </section>
    </div>
  );
}
