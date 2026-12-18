# Working in this repo

- Monorepo with npm workspaces: `apps/web` (Next.js 16, App Router, Tailwind 4), `packages/shared` (plain TypeScript, imported as `@kornfield/shared`), `supabase/migrations` (SQL).
- Run `npm run typecheck`, `npm test` and `npm run build` from the root before pushing.
- Permissions: change `packages/shared/src/roles.ts` and the matching row-level security policies together.
- Money is integer cents everywhere (`*_cents` columns, `formatCents`).
- Next.js 16 uses `proxy.ts` (not middleware.ts) for the Supabase session refresh.
- Never commit secrets. Environment variables are listed in `apps/web/.env.example`.
- Keep `previews/` static and self-contained; don't import app code there.
