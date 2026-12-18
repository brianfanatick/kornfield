# Database (Supabase)

Migrations in `migrations/` run in filename order. Apply them with the Supabase CLI:

```bash
npx supabase link --project-ref <staging project ref>
npx supabase db push
```

Two projects: **staging** and **production**, both in a US East region. Never point local development at production.

Roles live in `profiles.role`. Row-level security in `20261218000000_core.sql` mirrors `packages/shared/src/roles.ts`; change both together.
