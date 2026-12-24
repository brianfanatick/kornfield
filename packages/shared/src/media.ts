/**
 * Product photos were copied from kornfieldonline.com/wp-content/uploads into
 * apps/web/public/media (resized to 1200px webp). Map an old WordPress upload URL
 * to the local copy; anything else passes through unchanged.
 */
const WP_UPLOADS = /^https?:\/\/(?:www\.)?kornfieldonline\.com\/wp-content\/uploads\/(.+?)\.[a-z0-9]+$/i;

export function localMedia(src: string): string {
  const m = WP_UPLOADS.exec(src);
  return m ? `/media/${m[1]}.webp` : src;
}
