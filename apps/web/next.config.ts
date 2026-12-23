import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  images: {
    remotePatterns: [
      { protocol: "https", hostname: "kornfieldonline.com", pathname: "/wp-content/uploads/**" },
      { protocol: "https", hostname: "www.kornfieldonline.com", pathname: "/wp-content/uploads/**" },
    ],
  },
  // Old WordPress URLs that change shape in the new site. Product and category
  // URLs keep their WordPress paths so search rankings carry over.
  async redirects() {
    return [
      { source: "/plaques", destination: "/product-category/plaques", permanent: true },
      { source: "/product-category/awards", destination: "/awards", permanent: true },
      { source: "/product-category/signs", destination: "/signs", permanent: true },
      { source: "/product-category/store-dtf-transfers", destination: "/dtf", permanent: true },
      // Client stores now sit behind sign-in at /store/<slug>.
      { source: "/pfcu", destination: "/store/pfcu", permanent: false },
      { source: "/product-category/platinum-federal", destination: "/store/pfcu", permanent: false },
      { source: "/pfcu-2", destination: "/store/pfcu", permanent: false },
      { source: "/order-pfcu", destination: "/store/pfcu", permanent: false },
      { source: "/testimonials", destination: "/", permanent: true },
      { source: "/blog", destination: "/", permanent: true },
      { source: "/product-categories", destination: "/shop", permanent: true },
      { source: "/product-categories-fullwidth", destination: "/shop", permanent: true },
    ];
  },
  trailingSlash: false,
  transpilePackages: ["@kornfield/shared"],
};

export default nextConfig;
