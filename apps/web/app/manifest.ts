import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Kornfield Printing",
    short_name: "Kornfield",
    description: "Order printing, awards and signs, approve proofs, and track orders.",
    start_url: "/account",
    scope: "/",
    display: "standalone",
    background_color: "#ffffff",
    theme_color: "#0083c0",
    icons: [
      { src: "/icons/icon-192.png", sizes: "192x192", type: "image/png" },
      { src: "/icons/icon-512.png", sizes: "512x512", type: "image/png" },
      { src: "/icons/icon-maskable-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
}
