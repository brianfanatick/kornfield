-- Account creation and client stores (private storefronts for premium clients such as PFCU).
-- Permissions mirror packages/shared/src/roles.ts: members see their own store, staff see all,
-- owner and front desk manage stores.

-- Products sold only in a client store stay out of the public catalog.
alter table products add column if not exists visibility text not null default 'public'
  check (visibility in ('public', 'client'));

create table client_stores (
  id uuid primary key default gen_random_uuid(),
  account_id uuid not null unique references accounts on delete cascade,
  slug text not null unique check (slug ~ '^[a-z0-9-]+$'),
  name text not null,
  tagline text,
  welcome text,
  logo_url text,
  brand_color text check (brand_color ~ '^#[0-9a-fA-F]{6}$'),
  -- People who sign up with a confirmed email at one of these domains join the store's
  -- account as members. Leave empty to add members by hand only.
  email_domains text[] not null default '{}',
  active boolean not null default true,
  created_at timestamptz not null default now()
);
alter table account_products add column if not exists sort_order integer not null default 0;

alter table client_stores enable row level security;
create policy client_stores_read on client_stores for select using (is_staff() or account_id = my_account());
create policy client_stores_write on client_stores for all using (my_role() in ('owner', 'front_desk'));

-- A product is visible if it is public and active, the reader is staff, or it is in the reader's store.
create function can_see_product(pid integer) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from products p where p.id = pid and (
      (p.active and p.visibility = 'public')
      or is_staff()
      or exists (select 1 from account_products ap where ap.product_id = p.id and ap.account_id = my_account())))
$$;
revoke execute on function can_see_product(integer) from public;
grant execute on function can_see_product(integer) to anon, authenticated;

drop policy catalog_read on products;
create policy catalog_read on products for select using (can_see_product(id));
drop policy tiers_read on price_tiers;
create policy tiers_read on price_tiers for select using (can_see_product(product_id));
drop policy product_categories_read on product_categories;
create policy product_categories_read on product_categories for select using (can_see_product(product_id));
drop policy product_variants_read on product_variants;
create policy product_variants_read on product_variants for select using (can_see_product(product_id));
drop policy print_prices_read on print_prices;
create policy print_prices_read on print_prices for select using (can_see_product(product_id));
drop policy finishing_prices_read on finishing_prices;
create policy finishing_prices_read on finishing_prices for select using (can_see_product(product_id));
drop policy product_addons_read on product_addons;
create policy product_addons_read on product_addons for select using (can_see_product(product_id));

-- Accounts: people read their own; owner and front desk manage all.
create policy accounts_self_update on accounts for update
  using (id = my_account() and my_role() = 'customer')
  with check (id = my_account() and is_member = false and terms = 'prepay' and credit_limit_cents = 0 and tax_exempt = false);

-- Sign-up. Every new user gets a profile. A confirmed email at a client store's domain joins
-- that store as a member; anyone else gets their own account (individual, or business when
-- they give a company name). Unconfirmed store-domain sign-ups wait for confirmation.
create or replace function store_for_email(email text) returns uuid
language sql stable security definer set search_path = public as $$
  select account_id from client_stores
  where active and lower(split_part(email, '@', 2)) = any (select lower(d) from unnest(email_domains) d)
  limit 1
$$;
revoke execute on function store_for_email(text) from public, anon, authenticated;

create or replace function handle_new_user() returns trigger language plpgsql security definer set search_path = public as $$
declare
  store_account uuid := store_for_email(new.email);
  company text := nullif(trim(new.raw_user_meta_data ->> 'company'), '');
  full_name text := coalesce(nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''), new.email);
  own_account uuid;
begin
  if store_account is not null and new.email_confirmed_at is not null then
    insert into profiles (id, full_name, role, account_id) values (new.id, full_name, 'member', store_account);
  elsif store_account is not null then
    insert into profiles (id, full_name, role) values (new.id, full_name, 'customer');
  else
    insert into accounts (name, kind, email, phone)
    values (coalesce(company, full_name), case when company is null then 'individual' else 'business' end::account_kind,
            new.email, nullif(trim(new.raw_user_meta_data ->> 'phone'), ''))
    returning id into own_account;
    insert into profiles (id, full_name, role, account_id) values (new.id, full_name, 'customer', own_account);
  end if;
  return new;
end $$;

create or replace function handle_user_confirmed() returns trigger language plpgsql security definer set search_path = public as $$
declare store_account uuid := store_for_email(new.email);
begin
  if store_account is not null then
    update profiles set role = 'member', account_id = store_account
    where id = new.id and role = 'customer' and account_id is null;
  elsif not exists (select 1 from profiles where id = new.id and account_id is not null) then
    -- Store domain was removed before they confirmed: give them their own account.
    with a as (insert into accounts (name, kind, email) values (coalesce((select full_name from profiles where id = new.id), new.email), 'individual', new.email) returning id)
    update profiles set account_id = (select id from a) where id = new.id;
  end if;
  return new;
end $$;

create trigger on_auth_user_confirmed after update of email_confirmed_at on auth.users
  for each row when (old.email_confirmed_at is null and new.email_confirmed_at is not null)
  execute function handle_user_confirmed();
