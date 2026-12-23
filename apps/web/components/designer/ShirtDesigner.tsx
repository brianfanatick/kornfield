"use client";

import { useEffect, useRef } from "react";
import "./designer.css";

/** Maps catalog product slugs to the garment the designer opens with. */
const GARMENT_BY_SLUG: Record<string, string> = { "custom-design": "tee" };

export interface ShirtDesignerProps {
  /** Catalog product slug; picks the starting garment where one matches. */
  productSlug?: string;
  /** Garment to open first: "tee", "polo", "hoodie" or "sweat". */
  garment?: string;
}

/**
 * 3D apparel designer: customers upload artwork, pick a color and placement, and see it on a
 * rotating garment with print sizes in inches. three.js loads only when this component mounts.
 */
export function ShirtDesigner({ productSlug, garment }: ShirtDesignerProps) {
  const root = useRef<HTMLDivElement>(null);
  useEffect(() => {
    let cleanup: (() => void) | undefined;
    let cancelled = false;
    import("./engine.js").then(({ mount }) => {
      if (cancelled || !root.current) return;
      cleanup = mount(root.current, { garment: garment ?? (productSlug ? GARMENT_BY_SLUG[productSlug] : undefined) });
    });
    return () => { cancelled = true; cleanup?.(); };
  }, [productSlug, garment]);

  return (
    <div className="kd" ref={root}>
      <section className="kd-stage" data-k="stage" aria-label="3D garment preview">
        <p className="kd-hint">Drag your design to move it. Drag the background to turn the garment.</p>
        <p className="kd-empty" data-k="empty">Upload artwork to see it on the garment.</p>
        <p className="kd-loading" data-k="loading">Loading the 3D garment…</p>
        <div className="kd-view" data-k="view">
          <button type="button" data-v="front">Front</button>
          <button type="button" data-v="back">Back</button>
        </div>
      </section>
      <div className="kd-panel">
        <div data-k="garment-step">
          <h3>Garment</h3>
          <div className="kd-chips" data-k="products" />
        </div>
        <div>
          <h3>Your artwork</h3>
          <div className="kd-drop" data-k="drop">
            <label className="btn-primary cursor-pointer">
              Upload artwork
              <input data-k="file" type="file" accept="image/png,image/jpeg,image/svg+xml,image/webp" hidden />
            </label>
            <p>or drop a PNG, JPG or SVG here</p>
            <span className="kd-artname" data-k="artname" />
            <button type="button" className="kd-link" data-k="sample">Use the sample design</button>
          </div>
        </div>
        <div>
          <h3>Color <small data-k="colorname" /></h3>
          <div className="kd-swatches" data-k="swatches" />
        </div>
        <div>
          <h3>Placement <small data-k="areav" /></h3>
          <div className="kd-seg" data-k="sides">
            <button type="button" data-side="front">Front</button>
            <button type="button" data-side="back">Back</button>
          </div>
          <div className="kd-chips" data-k="presets" />
        </div>
        <div>
          <h3>Size and position</h3>
          <label className="kd-range"><span>Print width <b data-k="sizev" /></span><input data-k="size" type="range" min="1" max="12" step="0.25" aria-label="Print width in inches" /></label>
          <label className="kd-range"><span>Rotation <b data-k="rotv" /></span><input data-k="rot" type="range" min="-45" max="45" step="1" aria-label="Rotation in degrees" /></label>
          <div className="kd-row">
            <button type="button" className="btn-ghost" data-k="center">Center it</button>
            <button type="button" className="btn-ghost" data-k="reset">Reset</button>
          </div>
          <label className="kd-chk"><input type="checkbox" data-k="guides" defaultChecked /> Show print area</label>
          <p className="kd-note">Arrow keys nudge the design by ¼″ (hold Shift for 1″).</p>
        </div>
        <div>
          <h3>Print quality</h3>
          <div className="kd-dpi" data-k="dpi" />
        </div>
        <div className="kd-card">
          <h3>Your placement</h3>
          <div data-k="summary" />
          <p className="kd-note">Sizes are for an adult size large.</p>
          <button type="button" className="btn-gold mt-3 w-full" data-k="quote">Add to quote</button>
        </div>
        <p className="kd-credit" data-k="credit" />
      </div>
      <div className="kd-toast" data-k="toast" role="status" aria-live="polite" />
    </div>
  );
}
