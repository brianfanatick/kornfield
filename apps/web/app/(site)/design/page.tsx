import type { Metadata } from "next";
import { ShirtDesigner } from "@/components/designer/ShirtDesigner";

export const metadata: Metadata = {
  title: "Design your tee in 3D",
  description: "Upload your artwork, pick a shirt color and placement, and see it on a 3D t-shirt with exact print sizes in inches.",
};

export default function DesignPage() {
  return (
    <div className="container-k py-10">
      <h1 className="text-3xl font-bold">Design your tee</h1>
      <p className="mt-2 mb-6 max-w-2xl text-slate-600">Upload your artwork and place it exactly where you want it. Turn the shirt to check the back, and we&apos;ll use your placement for the proof.</p>
      <ShirtDesigner />
    </div>
  );
}
