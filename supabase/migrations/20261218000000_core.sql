-- Kornfield Printing core schema (Supabase / Postgres).
-- Roles are enforced twice: in the app (lib/permissions.ts) and here with row-level security.

create type app_role as enum ('owner', 'front_desk', 'production', 'member', 'customer', 'vendor');
create type account_kind as enum ('individual', 'business', 'school', 'nonprofit');
create type payment_terms as enum ('prepay', 'net15', 'net30');
create type job_stage as enum ('quote', 'order', 'invoice');
create type job_status as enum (
  'draft', 'quote_sent', 'quote_approved',
  'awaiting_artwork', 'proof_sent', 'proof_approved',
  'in_production', 'ready', 'completed', 'cancelled');
create type payment_method as enum ('card', 'check', 'cash', 'on_account');
create type po_status as enum ('draft', 'sent', 'confirmed', 'shipped', 'received');

-- Customer accounts: a person, or an organization such as a school or credit union (members).
create table accounts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  kind account_kind not null default 'individual',
  is_member boolean not null default false,
  terms payment_terms not null default 'prepay',
  credit_limit_cents integer not null default 0,
  tax_exempt boolean not null default false,
  tax_exempt_certificate_path text,
  email text, phone text,
  sms_opt_in boolean not null default false,
  created_at timestamptz not null default now()
);

create table vendors (
  id uuid primary key default gen_random_uuid(),
  name text not null, email text, phone text,
  created_at timestamptz not null default now()
);

-- One row per signed-in user (Supabase auth.users).
create table profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  role app_role not null default 'customer',
  account_id uuid references accounts,
  vendor_id uuid references vendors,
  can_approve_orders boolean not null default false, -- member-side approvers (for example a school office)
  created_at timestamptz not null default now()
);

create table categories (
  id serial primary key, slug text unique not null, name text not null,
  parent_id integer references categories
);

create table products (
  id serial primary key,
  slug text unique not null, name text not null, sku text,
  category_id integer references categories,
  description text, images text[] not null default '{}',
  base_price_cents integer, -- null = quote only
  options jsonb not null default '[]', -- sizes, materials, sides...
  active boolean not null default true,
  woo_id integer unique
);

-- Quantity price breaks (imported from the reference pricing site).
create table price_tiers (
  product_id integer references products on delete cascade,
  min_qty integer not null,
  unit_price_cents integer not null,
  primary key (product_id, min_qty)
);

-- Products and prices specific to a member account (for example the PFCU store).
create table account_products (
  account_id uuid references accounts on delete cascade,
  product_id integer references products on delete cascade,
  unit_price_cents integer,
  primary key (account_id, product_id)
);

-- A job is one record that moves quote -> order -> invoice (the Printavo model).
create table jobs (
  id uuid primary key default gen_random_uuid(),
  number serial unique,
  account_id uuid not null references accounts,
  title text not null,
  stage job_stage not null default 'quote',
  status job_status not null default 'draft',
  due_date date,
  assigned_to uuid references profiles,
  po_number text, -- customer purchase order, common for schools
  subtotal_cents integer not null default 0,
  tax_cents integer not null default 0,
  total_cents integer generated always as (subtotal_cents + tax_cents) stored,
  paid_cents integer not null default 0,
  notes text,
  created_by uuid references profiles,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table job_items (
  id uuid primary key default gen_random_uuid(),
  job_id uuid not null references jobs on delete cascade,
  product_id integer references products,
  description text not null,
  quantity integer not null check (quantity > 0),
  unit_price_cents integer not null,
  options jsonb not null default '{}'
);

-- Artwork and proofs live in Supabase Storage; rows point at them.
create table job_files (
  id uuid primary key default gen_random_uuid(),
  job_id uuid not null references jobs on delete cascade,
  kind text not null check (kind in ('artwork', 'proof', 'other')),
  storage_path text not null, file_name text not null, size_bytes bigint,
  approved_at timestamptz, approved_by uuid references profiles,
  uploaded_by uuid references profiles,
  created_at timestamptz not null default now()
);

create table payments (
  id uuid primary key default gen_random_uuid(),
  job_id uuid not null references jobs,
  method payment_method not null,
  amount_cents integer not null,
  reference text, -- Square payment id or check number
  recorded_by uuid references profiles,
  created_at timestamptz not null default now()
);

create table purchase_orders (
  id uuid primary key default gen_random_uuid(),
  number serial unique,
  vendor_id uuid not null references vendors,
  job_id uuid references jobs,
  status po_status not null default 'draft',
  expected_date date, tracking text,
  created_at timestamptz not null default now()
);

create table po_items (
  id uuid primary key default gen_random_uuid(),
  po_id uuid not null references purchase_orders on delete cascade,
  description text not null, quantity integer not null, unit_cost_cents integer
);

-- Who changed what. Written by the app and by triggers; never editable.
create table activity_log (
  id bigserial primary key,
  actor uuid references profiles,
  entity text not null, entity_id text not null,
  action text not null, detail jsonb,
  created_at timestamptz not null default now()
);

-- Helpers for policies
create function my_role() returns app_role language sql stable security definer as
  $$ select role from profiles where id = auth.uid() $$;
create function my_account() returns uuid language sql stable security definer as
  $$ select account_id from profiles where id = auth.uid() $$;
create function my_vendor() returns uuid language sql stable security definer as
  $$ select vendor_id from profiles where id = auth.uid() $$;
create function is_staff() returns boolean language sql stable as
  $$ select my_role() in ('owner', 'front_desk', 'production') $$;

alter table accounts enable row level security;
alter table profiles enable row level security;
alter table jobs enable row level security;
alter table job_items enable row level security;
alter table job_files enable row level security;
alter table payments enable row level security;
alter table purchase_orders enable row level security;
alter table po_items enable row level security;
alter table account_products enable row level security;
alter table activity_log enable row level security;
alter table products enable row level security;
alter table price_tiers enable row level security;
alter table categories enable row level security;
alter table vendors enable row level security;

-- Catalog is public to read, staff-only to change.
create policy catalog_read on products for select using (active or is_staff());
create policy catalog_write on products for all using (my_role() in ('owner', 'front_desk'));
create policy tiers_read on price_tiers for select using (true);
create policy tiers_write on price_tiers for all using (my_role() in ('owner', 'front_desk'));
create policy cats_read on categories for select using (true);
create policy cats_write on categories for all using (my_role() in ('owner', 'front_desk'));

-- Customers and members see only their own account and its jobs.
create policy accounts_read on accounts for select using (is_staff() or id = my_account());
create policy accounts_write on accounts for all using (my_role() in ('owner', 'front_desk'));
create policy profiles_self on profiles for select using (id = auth.uid() or is_staff());
create policy profiles_admin on profiles for all using (my_role() = 'owner');
create policy account_products_read on account_products for select using (is_staff() or account_id = my_account());

create policy jobs_read on jobs for select using (is_staff() or account_id = my_account());
create policy jobs_customer_insert on jobs for insert with check (account_id = my_account() and stage = 'quote');
create policy jobs_staff_write on jobs for update using (is_staff());
create policy job_items_read on job_items for select using (exists (select 1 from jobs j where j.id = job_id and (is_staff() or j.account_id = my_account())));
create policy job_items_staff on job_items for all using (my_role() in ('owner', 'front_desk'));
create policy job_files_read on job_files for select using (exists (select 1 from jobs j where j.id = job_id and (is_staff() or j.account_id = my_account())));
create policy job_files_upload on job_files for insert with check (exists (select 1 from jobs j where j.id = job_id and (is_staff() or j.account_id = my_account())));

-- Money: only owner and front desk record payments; customers can read their own.
create policy payments_read on payments for select using (my_role() in ('owner', 'front_desk') or exists (select 1 from jobs j where j.id = job_id and j.account_id = my_account()));
create policy payments_write on payments for insert with check (my_role() in ('owner', 'front_desk'));

-- Vendors see only purchase orders addressed to them, never customer jobs.
create policy vendors_read on vendors for select using (is_staff() or id = my_vendor());
create policy po_read on purchase_orders for select using (is_staff() or vendor_id = my_vendor());
create policy po_vendor_update on purchase_orders for update using (vendor_id = my_vendor() or is_staff());
create policy po_items_read on po_items for select using (exists (select 1 from purchase_orders p where p.id = po_id and (is_staff() or p.vendor_id = my_vendor())));
create policy po_staff on purchase_orders for insert with check (my_role() in ('owner', 'front_desk'));

create policy activity_owner on activity_log for select using (my_role() = 'owner');
