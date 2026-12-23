# Database (Supabase)

Migrations in `migrations/` run in filename order. Apply them with the Supabase CLI:

```bash
npx supabase link --project-ref <staging project ref>
npx supabase db push
```

Two projects: **staging** and **production**, both in a US East region. Never point local development at production.

Roles live in `profiles.role`. Row-level security in `20261218000000_core.sql` mirrors `packages/shared/src/roles.ts`; change both together.

## Catalog import

`seed/catalog/` holds the export of kornfieldonline.com (814 products, 64 categories, print price tables, finishing, sign and banner add-ons). See `seed/catalog/README.md`.

```bash
npm run import:catalog -- --dry-run            # check the files
SUPABASE_URL=https://<ref>.supabase.co SUPABASE_SERVICE_ROLE_KEY=<key> npm run import:catalog
```
Run it against staging first. It is safe to re-run. The service role key bypasses row-level security, so keep it on your machine only.
