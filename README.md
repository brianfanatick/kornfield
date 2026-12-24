# Kornfield Printing

One repository for Kornfield's web app, mobile app, database and design previews.

| Folder | What it is |
|---|---|
| `apps/web` | Web app (Next.js, installable as a PWA): storefront, customer and member portal, vendor portal, shop admin |
| `apps/mobile` | Mobile app (Expo), added later on the same backend |
| `packages/shared` | Code both apps share: roles and permissions, job statuses, pricing, money |
| `supabase` | Database schema and row-level security (roles enforced in the database) |
| `previews` | Static design previews; each folder deploys as its own Vercel project |

## Run the web app locally
```bash
nvm use            # Node 22
npm install
cp apps/web/.env.example apps/web/.env.local   # fill in the Supabase staging keys
npm run dev        # http://localhost:3000
```
Without Supabase keys the public site still runs; sign-in shows a setup notice.

## Branches and deploys
- Every pull request gets a Vercel preview link and runs the checks in `.github/workflows/ci.yml`.
- `staging` deploys to the staging app (staging Supabase project).
- `main` deploys to production (production Supabase project). Changes reach `main` only through reviewed pull requests.

Vercel projects: the web app uses root directory `apps/web`; each preview uses its own folder (for example `previews/homepage`).

Staging (set up 2026-12-24): Vercel project `kornfield-web` (root `apps/web`) talks to the Supabase project `kornfield-staging`. Its env vars are `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` (the publishable key). The database was set up by running `supabase/migrations/*` and then `supabase/seed/sql/catalog-1..3.sql` in the SQL Editor.

## Roles
Owner, Front desk, Production, Member (schools and VIP clients), Customer, Vendor (suppliers).
Defined in `packages/shared/src/roles.ts` and enforced again by row-level security in `supabase/migrations`.

## Catalog
`npm run import:woo` pulls the public product catalog from the WordPress/WooCommerce site into `apps/web/data/`.
