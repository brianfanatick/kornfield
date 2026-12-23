"use client";

import { useActionState } from "react";
import { saveProfile, type ProfileState } from "./actions";

export function ProfileForm({ fullName, phone, smsOptIn, ownAccount }: { fullName: string; phone: string; smsOptIn: boolean; ownAccount: boolean }) {
  const [state, action, pending] = useActionState<ProfileState, FormData>(saveProfile, null);
  return (
    <form action={action} className="space-y-3">
      <label className="block text-sm font-semibold">Full name<input name="full_name" defaultValue={fullName} required className="field font-normal" /></label>
      {ownAccount && (
        <>
          <label className="block text-sm font-semibold">Phone<input name="phone" type="tel" defaultValue={phone} className="field font-normal" /></label>
          <label className="flex items-center gap-2 text-sm"><input type="checkbox" name="sms_opt_in" defaultChecked={smsOptIn} /> Text me order updates</label>
        </>
      )}
      {state?.error && <p className="text-sm text-red-600">{state.error}</p>}
      {state?.saved && <p className="text-sm text-green-700">Saved.</p>}
      <button disabled={pending} className="btn-primary">{pending ? "Saving..." : "Save"}</button>
    </form>
  );
}
