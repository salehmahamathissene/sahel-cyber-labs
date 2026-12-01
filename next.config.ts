import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Cache Components and Partial Prefetching are intentionally disabled during
  // the MVP. The product requires server-enforced, per-user progression
  // (80% knowledge gate, mastery gate, unlock order). Aggressive prerendering
  // interacts unpredictably with auth-gated dynamic routes; re-enable per-route
  // only after Supabase Auth + Drizzle are wired and covered by Playwright.
  cacheComponents: false,
  partialPrefetching: false,

  // Small hardening win; consistent with docs/security/THREAT_MODEL.md.
  poweredByHeader: false,
  reactStrictMode: true,

  // Tailwind 4 + Turbopack requires this loader rule. Do not remove.
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
