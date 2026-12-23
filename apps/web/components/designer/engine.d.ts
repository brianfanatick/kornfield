export interface MountOptions {
  /** URL folder holding the .glb models and sample-art.svg. Default "/designer/". */
  base?: string;
  /** Garment to open first: "tee", "polo", "hoodie" or "sweat". */
  garment?: string;
  /** Garments offered in the picker. Defaults to those with a confirmed model license. */
  garments?: string[];
}
export function mount(root: HTMLElement, opts?: MountOptions): () => void;
