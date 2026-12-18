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
      { source: "/product-category/platinum-federal", destination: "/pfcu", permanent: true },
      { source: "/pfcu-2", destination: "/pfcu", permanent: true },
      { source: "/order-pfcu", destination: "/pfcu", permanent: true },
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
