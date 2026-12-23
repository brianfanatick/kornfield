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

## Accounts and client stores

- Sign-up (`/signup`) creates a profile and the person's own account (business when they give a company name). Keep "Confirm email" on in Supabase Auth settings.
- Client stores (`client_stores`) are private storefronts for premium clients. The catalog import creates the PFCU store with its 26 products (`visibility = 'client'`, linked through `account_products`). Only staff and members of the store's account can see them; row-level security enforces this.
- Members join a store two ways: staff set `profiles.account_id` and `role = 'member'`, or the store lists email domains in `email_domains` and anyone who confirms an email at that domain joins automatically. Add a domain only for a domain the client controls.
- Make yourself Owner after signing up (SQL editor, staging first):

  ```sql
  update profiles set role = 'owner' where id = (select id from auth.users where email = 'you@example.com');
  ```
