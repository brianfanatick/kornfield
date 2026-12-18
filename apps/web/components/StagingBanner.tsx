import { site } from "@/lib/site";

export function StagingBanner() {
  if (!site.isStaging) return null;
  return (
    <div className="bg-gold px-4 py-1.5 text-center text-xs font-semibold text-ink">
      Staging preview. Orders and forms on this site are not live.
    </div>
  );
}
