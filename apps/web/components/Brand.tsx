import Image from "next/image";
import { serif } from "@/components/home/fonts";

/** Logo lockup from the approved design: tornado mark, KORNFIELD, PRINTING, SINCE 1972 (centered). */
export function Brand({ light = false, size = "md" }: { light?: boolean; size?: "md" | "sm" }) {
  const ink = light ? "text-white" : "text-brand";
  return (
    <span className="flex items-center gap-3">
      <span className={light ? "rounded-2xl bg-white p-2" : ""}>
        <Image src="/logo-mark.png" alt="" width={size === "md" ? 58 : 48} height={size === "md" ? 62 : 51} priority={!light} />
      </span>
      <span className="flex flex-col items-center text-center leading-none">
        <b className={`${serif.className} ${ink} font-black tracking-wide ${size === "md" ? "text-2xl sm:text-[28px]" : "text-2xl"}`}>KORNFIELD</b>
        <span className={`${ink} mt-1 flex items-center gap-2 text-[13px] font-bold tracking-[4px]`}>
          <span className="h-0.5 w-6 bg-gold" aria-hidden="true" />PRINTING<span className="h-0.5 w-6 bg-gold" aria-hidden="true" />
        </span>
        <small className={`mt-1 hidden text-[10px] font-semibold tracking-[3px] sm:block ${light ? "text-white" : "text-ink"}`}>SINCE 1972</small>
      </span>
    </span>
  );
}
