/** Visible only on staging: flags content the business still needs to supply. */
import { site } from "@/lib/site";

export function OwnerNote({ children }: { children: React.ReactNode }) {
  if (!site.isStaging) return null;
  return (
    <div className="my-6 rounded-md border-l-4 border-gold bg-gold-light p-4 text-sm">
      <strong>Needs content from Kornfield:</strong> {children}
    </div>
  );
}
